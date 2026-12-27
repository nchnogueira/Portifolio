# Downloads da Linguagem R no CRAN (2012–2025)

Pipeline paralelo de ETL e visualização da transição entre versões principais da linguagem R (2.x, 3.x e 4.x) a partir dos logs diários do CRAN.

![Diagrama de fluxo dos downloads do R por versão](results/GraficoFinal.png)

## Dados e método

- **Fonte:** logs diários do repositório `cran-logs.rstudio.com` (outubro de 2012 a abril de 2025, 4.569 arquivos `.csv.gz`, cerca de 1,7 GB).
- **Processamento:** paralelização com `future.apply` em 8 núcleos, reduzindo o tempo de processamento de aproximadamente 3 horas (sequencial) para cerca de 50 minutos.
- **Visualização:** diagrama Sankey construído com `ggsankey` e `ggplot2`.
- **Volume:** mais de 40 milhões de downloads consolidados, com pico em janeiro de 2023.

## Estrutura e execução

- `Grafico-DownloadsRVersao.Rproj`: projeto RStudio.
- `scr.R`: coleta/leitura dos logs, agregação paralela e geração dos gráficos em `results/`.
- `results/`: figuras exportadas (`DownloadsRVersao.png` e `GraficoFinal.png`).

Os arquivos brutos de log e o CSV consolidado são ignorados pelo `.gitignore` devido ao tamanho. Para reproduzir, abra `Grafico-DownloadsRVersao.Rproj` no RStudio e execute `scr.R` (com conexão à internet para baixar os logs históricos).
