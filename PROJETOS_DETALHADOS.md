# Detalhamento Técnico dos Projetos

Documentação complementar ao [README.md](README.md) com metodologia, bases de dados, resultados numéricos e produção científica de **Nícolas Chenquel Nogueira** (UENF/LAMET).

---

## Projetos de Engenharia de Dados e Aplicações Web

### 1. Atlas Histórico de Secas e Risco Hídrico do Estado do Rio de Janeiro (1981–2026)

Aplicação web estática para monitoramento multiescalar de secas nos 92 municípios fluminenses, desenvolvida no âmbito do mestrado em Ciências Naturais (UENF/LAMET).

- **Dados:** CHIRPS v3.0 (UCSB, resolução de 0,05°, aproximadamente 5,5 km) para precipitação e ERA5-Land (ECMWF, resolução de 0,1°) para temperatura média do ar a 2 m.
- **Processamento:** Harmonização espacial em 1.746 células sobre o estado, cálculo do balanço hídrico mensal (precipitação menos evapotranspiração potencial por Thornthwaite), ajuste da distribuição log-logística de três parâmetros via L-momentos e geração de 549 meses observados (janeiro de 1981 a setembro de 2026).
- **Modelagem preditiva:** Ajuste automático de modelos ARIMA célula a célula via critério AICc para projeção de 12 meses (outubro de 2026 a setembro de 2027), com intervalos de confiança de 80% e 95%.
- **Visualização:** Mapa em Leaflet/Canvas com textura hachurada para diferenciar projeções de observações e gráfico temporal sincronizado em Apache ECharts com exportação para CSV.
- **Acesso:** [nchnogueira.github.io/atlas-secas-rj](https://nchnogueira.github.io/atlas-secas-rj/) (cópia publicada em [nchnogueira.github.io/Portifolio/atlas-secas-rj](https://nchnogueira.github.io/Portifolio/atlas-secas-rj/))
- **Repositório dedicado:** [github.com/nchnogueira/atlas-secas-rj](https://github.com/nchnogueira/atlas-secas-rj)
- **Código local neste repositório:** [`docs/atlas-secas-rj/`](docs/atlas-secas-rj/) e [`tools/`](tools/)

### 2. ClimaRJ — Painel de Estações Automáticas do INMET (RJ)

Painel interativo estático para exploração de 15 anos de observações meteorológicas diárias (2011–2025) em 15 estações automáticas operadas pelo INMET no estado do Rio de Janeiro.

- **Arquitetura:** Pipeline desacoplado em Python (Pandas) que executa controle de qualidade, validação de cobertura temporal acima de 80% e agregação estatística (climatologia mensal, séries anuais, quantis e extremos históricos) em arquivos JSON estruturados.
- **Interface:** HTML5, CSS3 e JavaScript ES6+, com mapas em Leaflet (malhas GeoJSON dos 92 municípios fluminenses) e gráficos em Chart.js, publicados via GitHub Actions e GitHub Pages.
- **Acesso:** [nchnogueira.github.io/clima-rj-inmet](https://nchnogueira.github.io/clima-rj-inmet/)
- **Repositório:** [github.com/nchnogueira/clima-rj-inmet](https://github.com/nchnogueira/clima-rj-inmet)

### 3. Sci-Nogueira: Simulações Científicas e Aulas Interativas

Portal aberto voltado ao ensino de Ciências da Natureza (Biologia e Física), executável diretamente no navegador sem etapa de instalação ou build.

- **Módulos publicados (6):**
  - [Origem da Vida e Estudo da Evolução](https://nchnogueira.github.io/Sci-Nogueira/OrigemVida_Evolucao/)
  - [Simulador de Seleção Natural](https://nchnogueira.github.io/Sci-Nogueira/Selecao_Natural/) (baseado em agentes com cinco traços fenotípicos e curvas KDE)
  - [Tipos de Reprodução](https://nchnogueira.github.io/Sci-Nogueira/Tipos_Reproducao/)
  - [Genética Mendeliana, Divisão Celular e Biotecnologia](https://nchnogueira.github.io/Sci-Nogueira/Genetica_Mendeliana/) (quadro de Punnett interativo, simulação estocástica e CRISPR-Cas9)
  - [Células Procariontes e Eucariontes](https://nchnogueira.github.io/Sci-Nogueira/Citologia_Celulas/) (bancada virtual de microscopia em escala real, fichas vivas comparativas e quiz de revisão)
  - [FogueteLab — Foguetes de Garrafa PET](https://nchnogueira.github.io/Sci-Nogueira/Fisica_Foguetes/) (cinemática, balística e lançamentos no padrão MOBFOG)
- **Tecnologias:** HTML5, JavaScript (ES6+), p5.js, Tailwind CSS, KaTeX e GitHub Pages.
- **Portal:** [nchnogueira.github.io/Sci-Nogueira](https://nchnogueira.github.io/Sci-Nogueira/)
- **Repositório:** [github.com/nchnogueira/Sci-Nogueira](https://github.com/nchnogueira/Sci-Nogueira)

### 4. Simulador 3D do Experimento de Stern-Gerlach

Simulação tridimensional desenvolvida para a disciplina de Dualidade da Luz e da Partícula no Programa de Pós-Graduação em Ciências Naturais (UENF).

- **Objetivo:** Comparar a previsão clássica contínua, a quantização orbital de Bohr-Sommerfeld e o spin 1/2 de átomos de prata neutra atravessando um campo magnético não homogêneo.
- **Interface:** Renderização em WebGL/Three.js com controle orbital de câmera, impactos persistentes na placa detectora e equações renderizadas com KaTeX.
- **Tecnologias:** JavaScript, Three.js, WebGL, KaTeX, HTML5, CSS3 e GitHub Pages.
- **Acesso:** [nchnogueira.github.io/sim-stern-gerlach](https://nchnogueira.github.io/sim-stern-gerlach/)
- **Repositório:** [github.com/nchnogueira/sim-stern-gerlach](https://github.com/nchnogueira/sim-stern-gerlach)

### 5. Clima no Seu Nascimento

Aplicação web e versão Android offline (Capacitor) desenvolvida no LAMET/UENF para divulgação científica e educação climática.

- **Escopo:** Consulta histórica de temperatura do ar e precipitação acumulada na data de nascimento do usuário em até 5.563 municípios brasileiros (ERA5-Land 1950–2020), comparativo de normais climatológicas (1961–1990 vs 1991–2020), listras climáticas (Warming Stripes), comparador entre municípios, módulos de educação climática e quiz interativo.
- **Arquitetura:** ETL em DuckDB/Python gerando base estática para frontend em React, Vite, TypeScript, Tailwind CSS, Recharts e Leaflet, com Auth/Firestore/Hosting no Firebase e versão empacotada para Android via Capacitor.
- **Acesso:** [clima-nascimento-uenf.web.app](https://clima-nascimento-uenf.web.app/)

### 6. MeteoRApp: Plataforma Hidrometeorológica Interativa

Aplicação web desenvolvida no Laboratório de Meteorologia da UENF (LAMET) para consulta, controle de qualidade e visualização de estações meteorológicas.

- **Funcionalidades:** Integração com estações ligadas à rede Weather Underground, mapa dinâmico em Leaflet, filtros por intervalo temporal, tratamento de falhas e exportação de relatórios gráficos. Conta também com protótipo v2 em HTML/CSS/JavaScript e Leaflet.
- **Tecnologias:** R, Shiny, Leaflet, Tidyverse, JavaScript e ShinyApps.io.
- **Acesso:** [pexcca-uenf.shinyapps.io/MeteoRApp](http://pexcca-uenf.shinyapps.io/MeteoRApp/)

### 7. Projetos Educacionais em Typst

Coleção de propostas pedagógicas, cadernos de atividades e gabaritos docentes diagramados em Typst e alinhados à BNCC.

- **Projetos publicados:** Oficina Colaborativa de Programação com *The Farmer Was Replaced* (Python e Pensamento Computacional), Feira de Ciências Integrada (6º ao 9º ano, com 24 roteiros de experimentos) e Interclasse Multissetorial (modelo titular–reserva).
- **Repositório:** [github.com/nchnogueira/projetos-educacionais](https://github.com/nchnogueira/projetos-educacionais)

### 8. Sistema de Gestão Escolar (Projeto Privado)

Aplicação web desenvolvida para apoiar a rotina administrativa e pedagógica de secretaria e coordenação escolar, sem exposição de dados sensíveis ou código privado neste repositório.

- **Arquitetura:** Interface administrativa em TypeScript e Vite sobre Firebase Auth e Cloud Firestore, integrada a diários de classe no Google Planilhas via Apps Script.
- **Privacidade e modelagem:** Separação entre base cadastral (acesso restrito à gestão) e base pedagógica (notas e frequência), vinculadas apenas por número de matrícula único e imutável.

### 9. Isaías & Vera Cabeleireiros

Website comercial responsivo desenvolvido como projeto freelance para negócio local em Nova Friburgo-RJ.

- **Tecnologias:** HTML5, CSS3 e JavaScript puro, com catálogo de serviços, mapa de localização e integração direta para agendamento via WhatsApp.
- **Acesso:** [isaiasverahair.github.io](https://isaiasverahair.github.io/)

---

## Frentes de Análise em Andamento no Mestrado (UENF/LAMET)

Além dos estudos independentes listados abaixo, a pesquisa de dissertação em andamento inclui pipelines em desenvolvimento voltados ao estado do Rio de Janeiro:

- Precipitação anual e índice SPI a partir da série diária CHIRPS v3.
- Processamento e climatologia da reanálise ERA5-Land em escala horária e diária.
- Análise de sensibilidade de completude temporal em séries de estações do INMET.
- Cruzamento de variáveis climáticas com dados de uso e cobertura da terra (MapBiomas).

---

## Análises Estatísticas e Estudos em R

### Tendências de Temperaturas Extremas em Campos dos Goytacazes-RJ (1961–2023)

![Banner de Apresentação](Analise_de_Tendencias_TMin_TMax_Campos/banner/BANNER_CPAM_NICOLAS_NOGUEIRA.png)
*Apresentado na Conferência Pan-Americana de Meteorologia (CPAM 2024, USP).*

- **Objetivo:** Avaliar tendências de longo prazo em extremos térmicos diurnos e noturnos no Norte Fluminense.
- **Base de dados:** Estação convencional do INMET (código 83698), série diária de 1961 a 2023 (63 anos).
- **Metodologia:** Cálculo de oito índices do ETCCDI (*Expert Team on Climate Change Detection and Indices*), teste não paramétrico de Mann-Kendall e estimador de declive de Sen ao nível de significância de 5%.
- **Resultados principais:**
  - TNn (mínima das temperaturas mínimas): +0,19 °C/década (tau = 0,20; p < 0,05).
  - TNx (máxima das temperaturas mínimas): +0,25 °C/década (tau = 0,41; p < 0,01).
  - TN90p (frequência de noites quentes): +1,62 dias/década (tau = 0,21; p < 0,05).
  - TXn (mínima das temperaturas máximas): +0,28 °C/década (tau = 0,30; p < 0,05).
  - Os índices diurnos TXx e TX90p não apresentaram tendência linear estatisticamente significativa, indicando aquecimento concentrado no período noturno.
- **Arquivos:** [`Analise_de_Tendencias_TMin_TMax_Campos/`](Analise_de_Tendencias_TMin_TMax_Campos/)

### Anomalias Térmicas Mensais em Campos dos Goytacazes-RJ (2011–2024)

![Matriz de Anomalias Térmicas](Anomalias_Temperatura_Campos/Graficos/Anomalias_CamposRJ_gt.png)
*Visualização tabular construída com o pacote `{gt}`.*

- **Objetivo:** Quantificar desvios térmicos mensais entre 2011 e 2024 frente à normal climatológica de 1981–2010.
- **Resultados:** Persistência de anomalias positivas em 2023–2024; em 2024, todos os meses com dado válido ficaram acima da média histórica. Maior anomalia positiva: +2,9 °C (maio de 2024). Maior anomalia negativa: -1,5 °C (novembro de 2011).
- **Arquivos:** [`Anomalias_Temperatura_Campos/`](Anomalias_Temperatura_Campos/)

### Precipitação Extrema no Rio Grande do Sul (Abril–Maio de 2024)

![Evolução Temporal da Precipitação Acumulada por Mesorregião](Evento_Precipitacao_Rio_Grande_do_Sul/plots/GifFinal.gif)
*Animação da precipitação acumulada nas mesorregiões do estado.*

- **Contexto:** Episódio de chuvas extremas na bacia do Guaíba e em 158 municípios gaúchos.
- **Processamento:** Padronização de dados horários de 43 estações automáticas do INMET, agregação espacial por mesorregião (GeoBR) e geração de gráficos animados.
- **Resultados:** Acumulados pontuais acima de 1.100 mm na Região Metropolitana de Porto Alegre e acima de 980 mm no Sudoeste Rio-Grandense durante o período analisado.
- **Arquivos:** [`Evento_Precipitacao_Rio_Grande_do_Sul/`](Evento_Precipitacao_Rio_Grande_do_Sul/)

### Evolução Histórica de Downloads da Linguagem R (2012–2025)

![Fluxo de Downloads do R por Versão](Numero_R_Downloads/results/GraficoFinal.png)
*Diagrama Sankey construído com `ggsankey` e processamento paralelo via `future.apply`.*

- **Escopo:** Transição entre versões principais da linguagem R (2.x, 3.x e 4.x) nos logs diários do CRAN (*The Comprehensive R Archive Network*).
- **Processamento:** ETL paralelo sobre 4.569 arquivos diários (`.csv.gz`, 1,7 GB), reduzindo o tempo de execução de cerca de 3 horas (sequencial) para cerca de 50 minutos (8 núcleos).
- **Volume:** Mais de 40 milhões de downloads consolidados, com pico registrado em janeiro de 2023.
- **Arquivos:** [`Numero_R_Downloads/`](Numero_R_Downloads/)

### Consumo de Álcool, IDH e Expectativa de Vida

![Correlação entre Consumo de Álcool e Expectativa de Vida](Correlacao_Alcool_e_Expectativa_de_Vida/Plot_Correlacao_Causalidade.png)
*Gráfico de dispersão construído com `ggplot2`, `ggtext` e `ggflags`.*

- **Objetivo didático:** Exemplo aplicado em oficinas de bioestatística para ilustrar por que correlação não implica causalidade.
- **Variáveis:** Consumo per capita de álcool puro, Índice de Desenvolvimento Humano (IDH) e expectativa de vida ao nascer em 45 países (*Our World in Data*).
- **Resultado:** Correlação de Spearman moderada e positiva (rho = 0,49; p < 0,01), influenciada pela variável de confusão socioeconômica (IDH).
- **Arquivos:** [`Correlacao_Alcool_e_Expectativa_de_Vida/`](Correlacao_Alcool_e_Expectativa_de_Vida/)

---

## Produção Científica e Publicações

1. **Influência do El Niño–Oscilação Sul (ENOS) sobre as médias mensais de temperatura e precipitação no Estado do Rio de Janeiro**  
   **NOGUEIRA, N. C.**; SANTANA, G. R. A.; SANTOS, E. B. (2026).  
   Submetido ao 4º ClimaTecBr. Análise de correlação de Pearson entre o Índice Oceânico Niño (ION/NOAA) e médias mensais de temperatura e precipitação (ERA5-Land, 1981–2025) no estado do Rio de Janeiro.

2. **Análise Espacial e Temporal das Temperaturas Máximas Anuais no Estado do Rio de Janeiro**  
   **NOGUEIRA, N. C.**; SANTANA, G. R. A.; HOLENDER, B. V.; SANTOS, E. B. (2025).  
   Revista Educação, Clima e Tecnologias (Editora NUPEM/UFRJ) / 3º ClimaTecBr.

3. **Caracterização Temporal da Temperatura do Ar em Campos dos Goytacazes-RJ: Padrões e Tendências Climáticas**  
   SANTOS, E. B.; SANTANA, G. R. A.; **NOGUEIRA, N. C.**; HOLENDER, B. V. (2025).  
   Anais do 22º Congresso Nacional de Meio Ambiente de Poços de Caldas.

4. **Mapeamento Bibliométrico da Relação entre Libras e Educação: Uma Revisão Integrativa com Bibliometrix**  
   MIRANDA, A. E. S.; **NOGUEIRA, N. C.**; SILVA, L. R. (2024).  
   Coletânea Interdisciplinar dos Espaços Surdos, v. 1, p. 73–86. Even3 Publicações. ISBN: 978-65-272-08.

5. **Análise de Índices de Extremos Climáticos (SPI e SPEI) na Região Hidrográfica Baixo Paraíba do Sul e Itabapoana**  
   SANTOS, E. B.; SANTANA, G. R. A.; **NOGUEIRA, N. C.**; HOLENDER, B. V. (2023).  
   Livro Gestão Ambiental, v. 1, p. 113–122. Campina Grande: EPTEC. *(Entre os 15 melhores trabalhos do 20º Congresso Nacional de Meio Ambiente).*

6. **Livro: Um Guia Prático de Bioestatística com a Linguagem R**  
   **NOGUEIRA, N. C.**; BARBOZA, C. A. M.; PAIVA, P. C. (2023).  
   Instituto de Biodiversidade e Sustentabilidade (NUPEM/UFRJ). *(Menção Honrosa na 12ª Semana de Integração Acadêmica da UFRJ).*

---

## Licença

O código-fonte e as rotinas deste repositório seguem a [Licença MIT](LICENSE). Os dados meteorológicos e de reanálise seguem as licenças das instituições provedoras (INMET, ECMWF/Copernicus e UCSB/CHIRPS).
