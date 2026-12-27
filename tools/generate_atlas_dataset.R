# ==============================================================================
# PIPELINE DE GERAÇÃO DE DADOS: ATLAS DE SECAS DO ESTADO DO RIO DE JANEIRO
# CHIRPS v3 + ERA5-Land (1981-2025) -> SPEI (3, 6, 12, 24) + ARIMA Forecast h=3
# ==============================================================================

cat("Iniciando pipeline de geracao do Atlas de Secas do RJ...\n")
t_start <- Sys.time()

suppressPackageStartupMessages({
  library(duckdb)
  library(DBI)
  library(sf)
  library(geobr)
  library(dplyr)
  library(tidyr)
  library(jsonlite)
  library(parallel)
  library(trend)
  library(SPEI)
  library(forecast)
})

# Caminhos (configuráveis via variáveis de ambiente)
DB_CHIRPS <- Sys.getenv("CHIRPS_DB_PATH", "data/db/chirps_rj.duckdb")
DB_ERA5 <- Sys.getenv("ERA5_DB_PATH", "data/db/era5land_rj.duckdb")
OUT_DIR <- "docs/atlas-secas-rj/data"
dir.create(OUT_DIR, recursive = TRUE, showWarnings = FALSE)

# ------------------------------------------------------------------------------
# 1. CARREGAR METADADOS ESPACIAIS E MUNICÍPIOS (IBGE)
# ------------------------------------------------------------------------------
cat("\n[1/6] Carregando malha municipal do RJ via geobr...\n")
mun <- read_municipality(code_muni = "RJ", year = 2020, showProgress = FALSE)
mun <- st_transform(mun, 4326)

# Simplificar fronteiras para web e salvar GeoJSON
mun_simple <- st_simplify(mun, dTolerance = 0.003)
st_write(
  mun_simple[, c("code_muni", "name_muni")], 
  file.path(OUT_DIR, "muni_bounds.geojson"), 
  delete_dsn = TRUE, 
  quiet = TRUE
)
cat("  -> muni_bounds.geojson salvo com sucesso!\n")

# ------------------------------------------------------------------------------
# 2. CARREGAR PIXELS E SÉRIES DE PRECIPITAÇÃO (CHIRPS) E TEMPERATURA (ERA5)
# ------------------------------------------------------------------------------
cat("\n[2/6] Extraindo dados do DuckDB (CHIRPS v3 e ERA5-Land)...\n")
con_c <- dbConnect(duckdb(), DB_CHIRPS, read_only = TRUE)
con_e <- dbConnect(duckdb(), DB_ERA5, read_only = TRUE)

# Todos os pixels ordenados
pixels_chirps <- dbGetQuery(con_c, "
  SELECT DISTINCT lon, lat 
  FROM prec_mensal_pixel 
  ORDER BY lon, lat
")
pixels_chirps$pixel_id <- 0:(nrow(pixels_chirps) - 1)
n_pixels <- nrow(pixels_chirps)
cat(sprintf("  -> Total de pixels CHIRPS: %d\n", n_pixels))

# Associação espacial dos pixels com municípios
pts_sf <- st_as_sf(pixels_chirps, coords = c("lon", "lat"), crs = 4326, remove = FALSE)
joined_mun <- st_join(pts_sf, mun[, c("code_muni", "name_muni")])

# Tratar pixels de borda / litoral que não caíram exatamente no polígono
na_mun_idx <- which(is.na(joined_mun$name_muni))
if (length(na_mun_idx) > 0) {
  nearest_idx <- st_nearest_feature(pts_sf[na_mun_idx, ], mun)
  joined_mun$code_muni[na_mun_idx] <- mun$code_muni[nearest_idx]
  joined_mun$name_muni[na_mun_idx] <- mun$name_muni[nearest_idx]
}
pixels_chirps$code_muni <- as.character(joined_mun$code_muni)
pixels_chirps$name_muni <- as.character(joined_mun$name_muni)

# Matriz de precipitação (1746 pixels x 540 meses)
cat("  -> Carregando matriz de precipitacao mensal...\n")
prec_raw <- dbGetQuery(con_c, "
  SELECT lon, lat, data_mes, prec_mensal 
  FROM prec_mensal_pixel 
  ORDER BY lon, lat, data_mes
")
dbDisconnect(con_c, shutdown = TRUE)

# Vetor de datas
datas_unicas <- sort(unique(prec_raw$data_mes))
n_meses <- length(datas_unicas)
datas_str <- format(as.Date(datas_unicas), "%Y-%m")
cat(sprintf("  -> Periodo: %s a %s (%d meses)\n", datas_str[1], datas_str[n_meses], n_meses))

# Matriz de temperatura do ERA5-Land
cat("  -> Carregando matriz de temperatura mensal do ERA5-Land...\n")
temp_raw <- dbGetQuery(con_e, "
  SELECT lon, lat, ano, mes, temp_media_mensal 
  FROM era5_mensal 
  WHERE ano >= 1981 AND ano <= 2025
  ORDER BY lon, lat, ano, mes
")
dbDisconnect(con_e, shutdown = TRUE)

era_pixels <- temp_raw %>% 
  select(lon, lat) %>% 
  distinct() %>% 
  arrange(lon, lat)
era_pixels$era_id <- 1:nrow(era_pixels)

# Mapear cada pixel CHIRPS para o pixel ERA5 mais próximo
cat("  -> Associando cada pixel CHIRPS ao pixel ERA5 mais proximo...\n")
c_coords <- as.matrix(pixels_chirps[, c("lon", "lat")])
e_coords <- as.matrix(era_pixels[, c("lon", "lat")])

nearest_era_idx <- apply(c_coords, 1, function(pt) {
  dists <- (e_coords[, 1] - pt[1])^2 + (e_coords[, 2] - pt[2])^2
  which.min(dists)
})
pixels_chirps$era_id <- era_pixels$era_id[nearest_era_idx]

# Indexar tabelas para extração ultra-rápida em memória
cat("  -> Estruturando matrizes na RAM...\n")
# Matriz P: n_pixels linhas x n_meses colunas
prec_matrix <- matrix(prec_raw$prec_mensal, nrow = n_pixels, ncol = n_meses, byrow = TRUE)

# Tabela auxiliar de temperatura por era_id (n_era_pixels x n_meses)
temp_by_era <- temp_raw %>%
  arrange(lon, lat, ano, mes) %>%
  group_by(lon, lat) %>%
  summarise(temps = list(temp_media_mensal), .groups = "drop")
temp_matrix_by_era <- do.call(rbind, temp_by_era$temps)

# ------------------------------------------------------------------------------
# 3. METADADOS DE MUNICÍPIOS E GRID_META.JSON
# ------------------------------------------------------------------------------
cat("\n[3/6] Gerando grid_meta.json e datas.json...\n")
muni_list <- list()
for (i in 1:nrow(mun)) {
  m <- mun[i, ]
  bb <- st_bbox(m)
  cnt <- st_coordinates(st_centroid(st_geometry(m)))[1, ]
  c_code <- as.character(m$code_muni)
  px_count <- sum(pixels_chirps$code_muni == c_code)
  
  muni_list[[c_code]] <- list(
    code = c_code,
    name = as.character(m$name_muni),
    bbox = round(as.numeric(c(bb$xmin, bb$ymin, bb$xmax, bb$ymax)), 4),
    center = round(as.numeric(c(cnt["X"], cnt["Y"])), 4),
    pixel_count = px_count
  )
}

grid_meta <- list(
  pixels = lapply(1:n_pixels, function(i) {
    list(
      id = pixels_chirps$pixel_id[i],
      lon = round(pixels_chirps$lon[i], 4),
      lat = round(pixels_chirps$lat[i], 4),
      muni_code = pixels_chirps$code_muni[i],
      muni_name = pixels_chirps$name_muni[i]
    )
  }),
  municipalities = muni_list
)

write_json(grid_meta, file.path(OUT_DIR, "grid_meta.json"), auto_unbox = TRUE)

# Vetor com datas históricas + 3 meses projetados
datas_completo <- c(datas_str, "2026-01", "2026-02", "2026-03")
write_json(datas_completo, file.path(OUT_DIR, "dates.json"), auto_unbox = TRUE)

# ------------------------------------------------------------------------------
# 4. PROCESSAMENTO PARALELO DO SPEI (3, 6, 12, 24) E ARIMA FORECAST
# ------------------------------------------------------------------------------
cat("\n[4/6] Executando calculo do SPEI e Forecast ARIMA em paralelo (12 cores)...\n")

# Montar lista de dados para cada pixel
pixel_tasks <- vector("list", n_pixels)
for (i in 1:n_pixels) {
  era_idx <- pixels_chirps$era_id[i]
  pixel_tasks[[i]] <- list(
    id = pixels_chirps$pixel_id[i],
    lat = pixels_chirps$lat[i],
    prec = prec_matrix[i, ],
    temp = temp_matrix_by_era[era_idx, ]
  )
}

cores_usados <- min(12, detectCores())
cat(sprintf("  -> Inicializando cluster com %d workers...\n", cores_usados))
cl <- makeCluster(cores_usados)

# Exportar pacotes necessários aos workers
clusterEvalQ(cl, {
  suppressPackageStartupMessages({
    library(SPEI)
    library(forecast)
    library(trend)
  })
  
  # Função de ajuste robusto de SPEI
  calc_spei_safe <- function(d_ts, scale) {
    tryCatch({
      invisible(capture.output({
        obj <- spei(d_ts, scale = scale, distribution = "log-Logistic", na.rm = TRUE)
      }))
      vals <- as.numeric(obj$fitted)
      # Limitar valores extremos raros a [-4.5, 4.5]
      vals <- pmax(pmin(vals, 4.5), -4.5)
      round(vals, 2)
    }, error = function(e) {
      rep(NA_real_, length(d_ts))
    })
  }
  
  # Função de ajuste e projeção ARIMA (h=3)
  calc_arima_safe <- function(series_vec) {
    valid_idx <- which(!is.na(series_vec))
    if (length(valid_idx) < 24) {
      return(list(
        mean = c(0, 0, 0),
        lo80 = c(-1.28, -1.28, -1.28),
        hi80 = c(1.28, 1.28, 1.28),
        lo95 = c(-1.96, -1.96, -1.96),
        hi95 = c(1.96, 1.96, 1.96)
      ))
    }
    
    clean_series <- series_vec[valid_idx]
    tryCatch({
      fit <- auto.arima(
        ts(clean_series, frequency = 12),
        max.p = 2,
        max.q = 2,
        seasonal = FALSE,
        stepwise = TRUE
      )
      fc <- forecast(fit, h = 3)
      list(
        mean = round(as.numeric(fc$mean), 2),
        lo80 = round(as.numeric(fc$lower[, 1]), 2),
        hi80 = round(as.numeric(fc$upper[, 1]), 2),
        lo95 = round(as.numeric(fc$lower[, 2]), 2),
        hi95 = round(as.numeric(fc$upper[, 2]), 2)
      )
    }, error = function(e) {
      last_val <- tail(clean_series, 1)
      list(
        mean = round(rep(last_val, 3), 2),
        lo80 = round(rep(last_val - 1.28, 3), 2),
        hi80 = round(rep(last_val + 1.28, 3), 2),
        lo95 = round(rep(last_val - 1.96, 3), 2),
        hi95 = round(rep(last_val + 1.96, 3), 2)
      )
    })
  }
  
  # Função de tendência Mann-Kendall e Sen's Slope
  calc_trend_safe <- function(series_vec) {
    valid_vals <- na.omit(series_vec)
    if (length(valid_vals) < 30 || var(valid_vals) == 0) {
      return(list(slope_decade = 0, p_value = 1))
    }
    tryCatch({
      mk <- mk.test(valid_vals)
      sen <- sens.slope(valid_vals)
      list(
        slope_decade = round(as.numeric(sen$estimates) * 120, 3), # decenal
        p_value = round(as.numeric(mk$p.value), 4)
      )
    }, error = function(e) {
      list(slope_decade = 0, p_value = 1)
    })
  }
})

cat("  -> Processando todos os 1.746 pixels...\n")
results_pixels <- parLapply(cl, pixel_tasks, function(task) {
  # 1. PET Thornthwaite
  t_ts <- ts(task$temp, start = c(1981, 1), frequency = 12)
  pet <- thornthwaite(t_ts, lat = task$lat)
  
  # 2. Balanço Hídrico D = P - PET
  d_bal <- task$prec - as.numeric(pet)
  d_ts <- ts(d_bal, start = c(1981, 1), frequency = 12)
  
  # 3. SPEI para 3, 6, 12, 24
  spei_3  <- calc_spei_safe(d_ts, 3)
  spei_6  <- calc_spei_safe(d_ts, 6)
  spei_12 <- calc_spei_safe(d_ts, 12)
  spei_24 <- calc_spei_safe(d_ts, 24)
  
  # 4. Forecasts
  fc_3  <- calc_arima_safe(spei_3)
  fc_6  <- calc_arima_safe(spei_6)
  fc_12 <- calc_arima_safe(spei_12)
  fc_24 <- calc_arima_safe(spei_24)
  
  # 5. Tendências de longo prazo (SPEI-12)
  trend_12 <- calc_trend_safe(spei_12)
  
  # 6. Extremos históricos (pior seca e período mais úmido em SPEI-12)
  valid_12 <- spei_12
  min_val <- min(valid_12, na.rm = TRUE)
  min_idx <- which(valid_12 == min_val)[1]
  max_val <- max(valid_12, na.rm = TRUE)
  max_idx <- which(valid_12 == max_val)[1]
  
  list(
    id = task$id,
    spei = list("3" = spei_3, "6" = spei_6, "12" = spei_12, "24" = spei_24),
    forecast = list("3" = fc_3, "6" = fc_6, "12" = fc_12, "24" = fc_24),
    trend = trend_12,
    extremos = list(
      min_val = min_val, min_idx = min_idx - 1,
      max_val = max_val, max_idx = max_idx - 1
    )
  )
})

stopCluster(cl)
cat("  -> Processamento paralelo concluido com sucesso!\n")

# ------------------------------------------------------------------------------
# 5. AGREGAR MÉDIAS MUNICIPAIS E FORECAST MUNICIPAL
# ------------------------------------------------------------------------------
cat("\n[5/6] Calculando medias e projecoes por municipio...\n")
muni_codes <- names(muni_list)

muni_data <- list()
for (c_code in muni_codes) {
  px_indices <- which(pixels_chirps$code_muni == c_code)
  
  if (length(px_indices) == 0) next
  
  muni_spei <- list()
  muni_fc <- list()
  
  for (sc in c("3", "6", "12", "24")) {
    # Matriz dos pixels do município para essa escala
    mat_sc <- do.call(rbind, lapply(px_indices, function(idx) results_pixels[[idx]]$spei[[sc]]))
    # Média mensal
    mean_series <- round(colMeans(mat_sc, na.rm = TRUE), 2)
    muni_spei[[sc]] <- mean_series
    
    # Forecast na série municipal
    valid_vals <- mean_series[!is.na(mean_series)]
    fit <- auto.arima(ts(valid_vals, frequency = 12), max.p = 2, max.q = 2, seasonal = FALSE, stepwise = TRUE)
    fc <- forecast(fit, h = 3)
    muni_fc[[sc]] <- list(
      mean = round(as.numeric(fc$mean), 2),
      lo80 = round(as.numeric(fc$lower[, 1]), 2),
      hi80 = round(as.numeric(fc$upper[, 1]), 2),
      lo95 = round(as.numeric(fc$lower[, 2]), 2),
      hi95 = round(as.numeric(fc$upper[, 2]), 2)
    )
  }
  
  # Tendência municipal (SPEI-12)
  valid_12 <- na.omit(muni_spei[["12"]])
  mk <- mk.test(valid_12)
  sen <- sens.slope(valid_12)
  min_val <- min(valid_12)
  min_idx <- which(muni_spei[["12"]] == min_val)[1]
  max_val <- max(valid_12)
  max_idx <- which(muni_spei[["12"]] == max_val)[1]
  
  muni_data[[c_code]] <- list(
    spei = muni_spei,
    forecast = muni_fc,
    trend = list(
      slope_decade = round(as.numeric(sen$estimates) * 120, 3),
      p_value = round(as.numeric(mk$p.value), 4)
    ),
    extremos = list(
      min_val = min_val, min_idx = min_idx - 1,
      max_val = max_val, max_idx = max_idx - 1
    )
  )
}

# ------------------------------------------------------------------------------
# 6. EXPORTAR ARQUIVOS OTIMIZADOS EM FORMATO JSON
# ------------------------------------------------------------------------------
cat("\n[6/6] Gravando matrizes JSON compactas para a aplicacao estatica...\n")

# Para cada escala, exportar spei_{escala}.json
for (sc in c("3", "6", "12", "24")) {
  cat(sprintf("  -> Gravando spei_%s.json...\n", sc))
  
  pixel_matrix <- lapply(results_pixels, function(res) {
    # Converte NA para NULL para que vire null no JSON
    vals <- res$spei[[sc]]
    ifelse(is.na(vals), NA, vals)
  })
  
  muni_dict <- lapply(muni_data, function(m) m$spei[[sc]])
  
  payload <- list(
    scale = as.integer(sc),
    pixels = pixel_matrix,
    municipalities = muni_dict
  )
  
  write_json(payload, file.path(OUT_DIR, sprintf("spei_%s.json", sc)), auto_unbox = TRUE, digits = 2)
}

# Exportar forecast.json com todos os pixels e municípios
cat("  -> Gravando forecast.json...\n")
forecast_payload <- list(
  pixels = lapply(results_pixels, function(res) {
    list(
      forecast = res$forecast,
      trend = res$trend,
      extremos = res$extremos
    )
  }),
  municipalities = lapply(muni_data, function(m) {
    list(
      forecast = m$forecast,
      trend = m$trend,
      extremos = m$extremos
    )
  })
)
write_json(forecast_payload, file.path(OUT_DIR, "forecast.json"), auto_unbox = TRUE, digits = 2)

t_end <- Sys.time()
cat(sprintf("\n=== PIPELINE CONCLUIDO COM SUCESSO EM %.1f MINUTOS! ===\n", difftime(t_end, t_start, units = "mins")))
