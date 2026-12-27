# Consumo de Álcool, IDH e Expectativa de Vida

Estudo exploratório bivariado em 45 países utilizado em oficinas de bioestatística para demonstrar a diferença entre correlação estatística e causalidade.

![Dispersão entre consumo de álcool e expectativa de vida](Plot_Correlacao_Causalidade.png)

## Dados e método

- **Fonte:** *Our World in Data* (cópias em `.rds` salvas em `BackupDados/`).
- **Pacotes principais:** `tidyverse`, `countrycode` e `ggflags`.
- **Resultado:** correlação de Spearman moderada e positiva (rho = 0,49; p < 0,01), influenciada pelo Índice de Desenvolvimento Humano (IDH) como variável de confusão.

## Estrutura e execução

- `Correlacao Alcool e Expectativa de Vida.Rproj`: projeto RStudio.
- `Script.R`: carregamento dos dados, junção das bases, teste de correlação e geração do gráfico.
- `BackupDados/`: datasets em formato RDS.
- `Plots/`: figuras exportadas.

Para reproduzir, abra o arquivo `.Rproj` no RStudio e execute `Script.R`.
