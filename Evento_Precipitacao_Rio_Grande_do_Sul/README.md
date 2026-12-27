# Precipitação Extrema no Rio Grande do Sul (Abril–Maio de 2024)

Análise espaço-temporal das chuvas extremas de abril e maio de 2024 no Rio Grande do Sul, com agregação por mesorregião a partir de estações automáticas do INMET.

![Animação da precipitação acumulada por mesorregião](plots/GifFinal.gif)

## Dados e método

- **Fontes:** séries horárias de 43 estações automáticas do INMET/BDMEP (`dados/`) e malhas territoriais oficiais via `geobr`.
- **Pacotes principais:** `tidyverse`, `sf`, `geobr`, `patchwork`, `ggspatial`, `ggtext`, `ggrepel`, `showtext` e `magick`.
- **Principais resultados:** acumulados pontuais superiores a 1.100 mm na Região Metropolitana de Porto Alegre e superiores a 980 mm no Sudoeste Rio-Grandense durante o intervalo monitorado.

## Estrutura e execução

- `Precipitacao_Rio_Grande_do_Sul.Rproj`: projeto RStudio.
- `ScriptChuvasExtremasRS.R`: leitura das estações, agregação espacial, geração dos gráficos por mesorregião e montagem da animação GIF.
- `dados/`: arquivos CSV horários das estações do INMET.
- `plots/`: gráficos estáticos por mesorregião e `GifFinal.gif`.

Para reproduzir, abra `Precipitacao_Rio_Grande_do_Sul.Rproj` no RStudio e execute `ScriptChuvasExtremasRS.R`.
