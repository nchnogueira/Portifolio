# Tendências de Temperaturas Mínimas e Máximas em Campos dos Goytacazes-RJ (1961–2023)

Análise de tendências de longo prazo em oito índices de extremos climáticos do ETCCDI para a estação convencional do INMET 83698, apresentada na Conferência Pan-Americana de Meteorologia (CPAM 2024, USP).

![Banner CPAM 2024](banner/BANNER_CPAM_NICOLAS_NOGUEIRA.png)

## Dados e método

- **Fonte:** INMET/BDMEP, estação `83698` (Campos dos Goytacazes-RJ), período de 1961 a 2023.
- **Índices:** oito índices térmicos recomendados pelo ETCCDI (*Expert Team on Climate Change Detection and Indices*).
- **Testes estatísticos:** Mann-Kendall (nível de significância de 5%) e estimador de declive de Sen.
- **Principais resultados:** tendências significativas de aquecimento em TNn (+0,19 °C/década), TNx (+0,25 °C/década), TXn (+0,28 °C/década) e TN90p (+1,62 dias/década). TXx e TX90p não apresentaram tendência linear significativa.

## Estrutura e execução

- `Projeto_Congresso.Rproj`: projeto RStudio.
- `Script.R`: rotina completa de cálculo dos índices, testes e geração dos gráficos.
- `dados/`: série diária em CSV.
- `plots/`, `mapa/` e `banner/`: saídas gráficas, mapa QGIS e pôster do congresso.

Para reproduzir, abra `Projeto_Congresso.Rproj` no RStudio e execute `Script.R` (ou rode `Rscript Script.R` a partir deste diretório).
