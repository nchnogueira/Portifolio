# Anomalias Térmicas Mensais em Campos dos Goytacazes-RJ (2011–2024)

Quantificação e visualização dos desvios mensais de temperatura média em relação à normal climatológica de 1981–2010 na estação convencional do INMET 83698.

![Tabela de anomalias térmicas](Graficos/Anomalias_CamposRJ_gt.png)

## Dados e método

- **Fonte:** INMET/BDMEP (série mensal 2000–2024 e normal climatológica 1981–2010).
- **Saídas:** tabela formatada em mapa de calor (`{gt}`) e gráfico combinado de anomalias (`{ggplot2}`).
- **Principais resultados:** em 2024, todos os meses com dado válido registraram anomalia positiva, com pico de +2,9 °C em maio de 2024. O menor desvio da série analisada foi -1,5 °C em novembro de 2011.

## Estrutura e execução

- `AnomaliasTemperaturaCampos.Rproj`: projeto RStudio.
- `Script.R`: preparação dos dados, cálculo das anomalias e exportação das figuras.
- `Dados/`: arquivos brutos do INMET.
- `Graficos/`: visualizações geradas.

Para reproduzir, abra `AnomaliasTemperaturaCampos.Rproj` no RStudio e execute `Script.R`.
