# Nícolas Chenquel Nogueira

[![Licença: MIT](https://img.shields.io/badge/Licença-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Linguagem R](https://img.shields.io/badge/Linguagem-R-276DC3?logo=R)](https://www.r-project.org)
[![Python](https://img.shields.io/badge/Python-3.x-3776AB?logo=Python)](https://www.python.org)

Mestrando em Ciências Naturais pela Universidade Estadual do Norte Fluminense Darcy Ribeiro (UENF/LAMET), bolsista CAPES, e Licenciado em Ciências Biológicas pela Universidade Federal do Rio de Janeiro (NUPEM/UFRJ).

Este repositório reúne aplicações web científicas, pipelines de processamento climático e análises estatísticas reprodutíveis em R e Python.

- **Portfólio Web:** [nchnogueira.github.io/Portifolio](https://nchnogueira.github.io/Portifolio/) (publicado a partir de [`docs/`](docs/))
- **Atlas Interativo de Secas do RJ:** [nchnogueira.github.io/Portifolio/atlas-secas-rj](https://nchnogueira.github.io/Portifolio/atlas-secas-rj/)

---

## Áreas de Atuação

| Área | Escopo Técnico |
|---|---|
| Ciência de Dados e Estatística | R (Tidyverse), Python (Pandas, Polars), DuckDB para consultas fora da memória, análise inferencial e multivariada (PCA, clustering), séries temporais e painéis interativos em Shiny. |
| Climatologia e Geoprocessamento | Dados de satélite e reanálise (ERA5-Land, CHIRPS v3, INMET, HidroWeb/ANA), índices de extremos ETCCDI, índices de seca (SPI, SPEI), testes de tendência de Mann-Kendall e Sen, pacotes R `terra`, `sf`, `exactextractr` e Google Earth Engine. |
| Desenvolvimento Web | JavaScript (ES6+), Three.js/WebGL, p5.js, Leaflet, ECharts, Tailwind CSS, FastAPI, renderização matemática com KaTeX e automação via GitHub Actions. |
| Educação e Docência | Ensino de Ciências, Biologia, Química, Estatística Aplicada e Informática na educação básica e técnica. Aprendizagem baseada em projetos (PBL), STEAM, livros didáticos abertos e minicursos de programação em R. |

---

## Projetos em Destaque

- [**Atlas Histórico de Secas e Risco Hídrico do RJ (1981–2026)**](https://nchnogueira.github.io/atlas-secas-rj/): Aplicação web estática para monitoramento multiescalar de secas (SPEI-3, 6, 12 e 24) em 1.746 células (~5,5 km) nos 92 municípios fluminenses. Reúne 549 meses observados (CHIRPS v3 e ERA5-Land) e projeção ARIMA de 12 meses (2026–2027). Repositório dedicado em [nchnogueira/atlas-secas-rj](https://github.com/nchnogueira/atlas-secas-rj) e cópia publicada em [`docs/atlas-secas-rj/`](docs/atlas-secas-rj/).
- [**ClimaRJ — Estações Automáticas do INMET**](https://nchnogueira.github.io/clima-rj-inmet/): Painel interativo de 15 anos (2011–2025) de dados diários em 15 estações automáticas do INMET no Rio de Janeiro, com pipeline em Python (Pandas), validação de cobertura acima de 80% e visualização em Leaflet e Chart.js ([repositório](https://github.com/nchnogueira/clima-rj-inmet)).
- [**Sci-Nogueira**](https://nchnogueira.github.io/Sci-Nogueira/): Portal aberto de aulas e simuladores interativos de Biologia e Física diretamente no navegador ([repositório](https://github.com/nchnogueira/Sci-Nogueira)). Reúne 6 módulos publicados: [Origem da Vida e Evolução](https://nchnogueira.github.io/Sci-Nogueira/OrigemVida_Evolucao/), [Seleção Natural](https://nchnogueira.github.io/Sci-Nogueira/Selecao_Natural/), [Tipos de Reprodução](https://nchnogueira.github.io/Sci-Nogueira/Tipos_Reproducao/), [Genética Mendeliana](https://nchnogueira.github.io/Sci-Nogueira/Genetica_Mendeliana/), [Células Procariontes e Eucariontes](https://nchnogueira.github.io/Sci-Nogueira/Citologia_Celulas/) e [FogueteLab](https://nchnogueira.github.io/Sci-Nogueira/Fisica_Foguetes/).
- [**Simulador 3D do Experimento de Stern-Gerlach**](https://nchnogueira.github.io/sim-stern-gerlach/): Simulação em Three.js/WebGL que compara a previsão clássica, a quantização orbital de Bohr-Sommerfeld e o spin 1/2 de átomos de prata em campo magnético não homogêneo ([repositório](https://github.com/nchnogueira/sim-stern-gerlach)).
- [**Clima no Seu Nascimento**](https://clima-nascimento-uenf.web.app/): Aplicação web (React, TypeScript, Recharts, Leaflet e Firebase) e versão Android offline (Capacitor) desenvolvida no LAMET/UENF para consultar temperatura e precipitação na data de nascimento em até 5.563 municípios brasileiros (ERA5-Land 1950–2020), incluindo comparativo de normais (1961–1990 vs 1991–2020), listras climáticas (Warming Stripes), comparador entre municípios e quiz.
- [**MeteoRApp**](http://pexcca-uenf.shinyapps.io/MeteoRApp/): Aplicação em R/Shiny do LAMET/UENF para consulta, mapeamento dinâmico e exportação de séries temporais de estações meteorológicas, com protótipo v2 em JavaScript/Leaflet.
- [**Projetos Educacionais em Typst**](https://github.com/nchnogueira/projetos-educacionais): Sequências didáticas, cadernos do aluno e gabaritos docentes alinhados à BNCC (*Oficina de Programação com The Farmer Was Replaced*, *Feira de Ciências Integrada* com 24 experimentos e *Interclasse Multissetorial*).
- **Sistema de Gestão Escolar (projeto privado)**: Plataforma web em TypeScript, Vite, Firebase Auth e Cloud Firestore integrada ao Google Planilhas (Apps Script) para cadastros, diários de classe, notas, frequência e boletins, com segregação entre base cadastral e pedagógica via matrícula.
- [**Isaías & Vera Cabeleireiros**](https://isaiasverahair.github.io/): Website institucional responsivo desenvolvido em HTML5, CSS3 e JavaScript sem frameworks, com catálogo de serviços, mapa e agendamento via WhatsApp.
- **Livro: Um Guia Prático de Bioestatística com a Linguagem R**: Material didático aberto publicado no NUPEM/UFRJ (2023), premiado com Menção Honrosa na 12ª SIAC/UFRJ.

No mestrado em Ciências Naturais (UENF/LAMET), também mantenho rotinas em andamento de precipitação anual e índice SPI via CHIRPS v3, processamento ERA5-Land horário/diário, análise de sensibilidade de completude em estações do INMET e cruzamento climático com uso e cobertura da terra (MapBiomas).

---

## Análises em R Disponíveis no Repositório

Cada diretório contém o projeto RStudio (`.Rproj`), o script principal, as saídas gráficas e um `README.md` com instruções de execução.

| Diretório | Descrição |
|---|---|
| [`Analise_de_Tendencias_TMin_TMax_Campos/`](Analise_de_Tendencias_TMin_TMax_Campos/) | Oito índices ETCCDI (1961–2023) na estação INMET 83698 em Campos dos Goytacazes-RJ, apresentados no CPAM 2024 (USP). |
| [`Anomalias_Temperatura_Campos/`](Anomalias_Temperatura_Campos/) | Desvios térmicos mensais (2011–2024) em relação à normal climatológica 1981–2010, visualizados em tabela `{gt}` e mapa de calor. |
| [`Evento_Precipitacao_Rio_Grande_do_Sul/`](Evento_Precipitacao_Rio_Grande_do_Sul/) | Análise espaço-temporal das chuvas extremas no Rio Grande do Sul (abril e maio de 2024) a partir de 43 estações automáticas do INMET. |
| [`Numero_R_Downloads/`](Numero_R_Downloads/) | Pipeline paralelo com `future.apply` sobre 4.569 logs diários do CRAN (2012–2025, 1,7 GB) e visualização em diagrama Sankey. |
| [`Correlacao_Alcool_e_Expectativa_de_Vida/`](Correlacao_Alcool_e_Expectativa_de_Vida/) | Análise bivariada de consumo per capita de álcool, IDH e expectativa de vida em 45 países para ensino de correlação e causalidade. |

O detalhamento metodológico, os resultados estatísticos e a lista de publicações estão em [PROJETOS_DETALHADOS.md](PROJETOS_DETALHADOS.md).

---

## Estrutura do Repositório

- `docs/`: código-fonte do portfólio web (`index.html`, `style.css`, `assets/`) e da aplicação interativa do Atlas (`atlas-secas-rj/`).
- `tools/`: scripts auxiliares em R e Python para geração, atualização e validação da base de dados do Atlas.
- `Analise_de_Tendencias_TMin_TMax_Campos/`, `Anomalias_Temperatura_Campos/`, `Evento_Precipitacao_Rio_Grande_do_Sul/`, `Numero_R_Downloads/`, `Correlacao_Alcool_e_Expectativa_de_Vida/`: estudos independentes em R.

---

## Contato e Identificadores

- **E-mail:** [nchnogueira@gmail.com](mailto:nchnogueira@gmail.com)
- **Currículo Lattes:** [lattes.cnpq.br/2784975258768462](https://lattes.cnpq.br/2784975258768462)
- **ORCID:** [0000-0002-5077-4130](https://orcid.org/0000-0002-5077-4130)
- **LinkedIn:** [linkedin.com/in/nchnogueira](https://www.linkedin.com/in/nchnogueira)
- **GitHub:** [github.com/nchnogueira](https://github.com/nchnogueira)
