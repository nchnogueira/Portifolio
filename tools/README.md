# Scripts Auxiliares (`tools/`)

Rotinas em R e Python utilizadas para gerar, atualizar e validar os arquivos estáticos publicados em `docs/atlas-secas-rj/data/`.

## Variáveis de ambiente

Os scripts que acessam bancos DuckDB locais não possuem caminhos fixos de máquina. Configure as variáveis abaixo antes de executá-los:

- `CHIRPS_DB_PATH`: caminho para o arquivo `chirps_rj.duckdb` (padrão: `data/db/chirps_rj.duckdb`).
- `ERA5_DB_PATH`: caminho para o arquivo `era5land_rj.duckdb` (padrão: `data/db/era5land_rj.duckdb`).

Exemplo em Linux/macOS:

```bash
export CHIRPS_DB_PATH=/caminho/para/chirps_rj.duckdb
export ERA5_DB_PATH=/caminho/para/era5land_rj.duckdb
python3 tools/check_chirps_data.py
Rscript tools/generate_atlas_dataset.R
```

## Descrição dos scripts

| Arquivo | Finalidade |
|---|---|
| `generate_atlas_dataset.R` | Extrai séries CHIRPS v3 e ERA5-Land do DuckDB, calcula SPEI-3/6/12/24, ajusta projeções ARIMA e exporta JSON/GeoJSON para `docs/atlas-secas-rj/data/`. |
| `export_high_res_shapes.R` | Exporta as malhas vetoriais municipais e estaduais em GeoJSON para o mapa. |
| `update_duckdb_monthly.py` | Atualiza a tabela agregada `prec_mensal_pixel` no banco DuckDB CHIRPS. |
| `check_chirps_data.py` | Inspeciona a cobertura mensal recente no banco DuckDB CHIRPS. |
| `verify_dates.py` | Valida a consistência de índices e dimensões entre `dates.json`, `spei_12.json` e `forecast.json`. |
| `record_presentation_video.py` | Rotina opcional com Playwright para captura de vídeo de apresentação da aplicação web em `docs/atlas-secas-rj/`. |
