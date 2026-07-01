# Arquitetura da skill

## Visão geral

A skill é acionada quando o usuário sinaliza um pedido de análise
qualitativa e produz um **relatório HTML autocontido** a partir da
mesma análise, com três camadas analíticas integradas e diferenciação
epistemológica explícita em cada uma.

```
        +---------------------------+
        |  Transcrição de entrada   |
        |  (.txt, .docx, .pdf, .md) |
        +-------------+-------------+
                      |
                      v
        +---------------------------+
        |  Passo 1: Finalidade      |
        |  (A / B / C, idioma)      |
        +-------------+-------------+
                      |
                      v
        +---------------------------+
        |  Passo 2: Auditoria       |
        |  (pseudonimização,        |
        |   quantificação, UCEs,    |
        |   glossário multilíngue)  |
        +-------------+-------------+
                      |
        +-------------+-------------+
        |         Análise           |
        +-------------+-------------+
        |    |            |        |
        v    v            v        v
    Camada 1  Camada 2  Camada 3   Síntese
   (IRaMuTeQ) (Coding)  (ACD)     integradora
        |
        v
    Passo 7: Limitações + Nota reflexiva
                      |
                      v
        +---------------------------+
        |  Passo 8: HTML            |
        |  (D3, ECharts, Cytoscape  |
        |  sob demanda via CDN)     |
        +-------------+-------------+
                      |
                      v
        +---------------------------+
        |  Passo 9: Autoavaliação   |
        |  (checklist obrigatório)  |
        +-------------+-------------+
                      |
                      v
        +---------------------------+
        |  Passo 10: Entrega        |
        |  (HTML via present_files) |
        +---------------------------+
```

## As três camadas analíticas

A skill mantém uma distinção clara entre camadas que operam com
objetos epistemológicos distintos.

### Camada 1 — Estatística textual lexicográfica

Inspiração: IRaMuTeQ (Camargo & Justo, 2013), operacionalizando o
método Reinert (1990).

Objeto: distribuição de formas lexicais no corpus.

Operações:

- Frequências brutas e ponderadas.
- Especificidades por subgrupo (qui-quadrado conceitual).
- Análise de similitude (grafo de co-ocorrência, Jaccard/cosseno).
- Classificação Hierárquica Descendente (CHD, método Reinert).
- Análise Fatorial de Correspondência (AFC).

Cuidado epistemológico: a skill declara que a CHD executada em modo
simulação (sem chamada externa ao IRaMuTeQ real) é uma reconstrução
conceitual, não o algoritmo iterativo original de Reinert. A partir da
v2.0.0-metodologia, cada figura da Camada 1 recebe a marcação
obrigatória `[reprodução conceitual]` quando o software dedicado
(IRaMuTeQ ou equivalente) não foi executado sobre o corpus.

### Camada 2 — Codificação axial e seletiva

Inspiração: ATLAS.ti, MAXQDA, NVivo — operacionalizando três
tradições de análise de conteúdo, **mantidas distintas**:

- **Bardin (2016)** — inferência sobre condições de produção;
  categorização temática a posteriori.
- **Krippendorff (2018)** — replicabilidade; α de Krippendorff ou
  percent agreement; unitização explícita.
- **Mayring (2014)** — formação indutiva ou aplicação dedutiva.

Objeto: conjunto de códigos (in vivo e analíticos) organizados em
categorias axiais e seletivas.

### Camada 3 — Análise crítica do discurso

Três tradições mantidas em subseções separadas, **não fundidas**:

- **Pêcheux/Orlandi** — formações discursivas, condições de
  produção, interdiscurso, paráfrase/polissemia, posições-sujeito.
- **Fairclough/Wodak/van Dijk** — modelo tridimensional; análise
  de transitividade e modalidade seguindo Halliday & Matthiessen
  (2014); ideologia e hegemonia.
- **Foucault** — enunciados, formação discursiva como sistema de
  dispersão, regimes de verdade, dispositivos.

Objeto: o discurso em suas condições de produção, seus efeitos de
sentido e seus regimes de verdade.

## Por que manter as tradições distintas

Fundir Pêcheux, Fairclough e Foucault produz falsa síntese: cada
tradição tem objeto e método distintos, e o valor analítico está
justamente na coexistência crítica. A skill enforça essa
separação como restrição absoluta no workflow.

## Fluxo de dados

Todo o processamento acontece em contexto (no chat), sem chamadas
externas para APIs de IRaMuTeQ, ATLAS.ti, MAXQDA ou NVivo. A skill
**simula** conceitualmente essas ferramentas, o que impõe honestidade
epistemológica: os *caveats* aparecem no Passo 7 (Limitações) e no
Passo 9 (Autoavaliação).

Como todo processamento é conceitual sobre o texto, o HTML gerado é
autocontido e portátil.

## Escolha de bibliotecas de visualização

A partir da v2.0.0-metodologia, a política é **carregamento sob
demanda**, para reduzir o peso do HTML entregue:

- **ECharts 5** — carregar sempre. `https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js`.
- **echarts-wordcloud 2** — carregar sempre que a Camada 1 for produzida.
- **Cytoscape.js 3** — carregar quando o relatório inclui mapa
  conceitual, rede de formações discursivas ou grafo de similitude
  com mais de 20 nós. Cytoscape é primeira escolha para grafos com
  clusters visuais nomeados.
- **D3 v7** — carregar apenas se o dendrograma da CHD ou uma
  visualização científica não coberta por ECharts for produzida.
- **Plotly.js** — carregar apenas se a interatividade científica de
  scatter/AFC (hover detalhado com metadados, exportação SVG
  configurável) for requisito do usuário. Em finalidade B, Plotly
  em geral é dispensável.

Todas via CDN, garantindo que o HTML seja **autocontido** e portátil.

## Componentes reutilizáveis (v2.0.0-metodologia)

### Bloco bilíngue paralelo

Estrutura em duas colunas (`display: grid; grid-template-columns: 1fr 1fr;`)
com tag de língua no topo de cada coluna. Aplicado em: proposição
central da síntese integradora; *bullets* do sumário executivo;
síntese ao final de cada cartão de recomendação. As duas versões
devem ser traduções recíprocas, não paráfrases. O bloco colapsa para
uma coluna em viewport inferior a 768 px.

### Cartão de recomendação por entidade

Estrutura: `grid-template-columns: 110px 1fr` no *desktop*,
colapsando para coluna única no *mobile*. Cabeçalho esquerdo com tag
(`Org-A`, `Comunidade 1`, etc.), nome pseudonimizado em fonte de
*display* e setor ou identificador funcional. Corpo direito com
título do diagnóstico (uma frase), parágrafo curto de leitura
discursiva, e três sub-blocos de ação em horizontes 90 dias /
12 meses / 36 meses. Borda esquerda em cor distinta por entidade
(variáveis CSS `--c-org-A ... --c-org-N`).

Utilizado na nova seção 7 do HTML (Recomendações consultivas)
quando a finalidade é B.

## Estrutura do repositório

```
qda-integrated-report/       # pasta da skill propriamente dita
├── SKILL.md                 # workflow em 10 passos, autoritativo
├── assets/
│   ├── color_palette.css    # paleta WCAG AA
│   ├── html_template.html   # esqueleto do relatório
│   └── transcript_input_template.txt
├── references/              # material teórico de consulta sob demanda
│   ├── apa7_master_references.md
│   ├── content_analysis_traditions.md
│   ├── design_principles.md
│   ├── discourse_analysis_traditions.md
│   ├── quality_criteria.md
│   └── software_visualizations.md
└── scripts/
    └── wcag_contrast_check.py

docs/                        # documentação técnica expandida
├── index.md
├── architecture.md          # este arquivo
├── installation.md
├── usage.md
├── methodology.md
├── references_apa7.md
├── faq.md
└── roadmap.md

.github/
├── ISSUE_TEMPLATE/
│   ├── bug_report.md
│   ├── feature_request.md
│   └── reference_suggestion.md
└── PULL_REQUEST_TEMPLATE.md

README.md                    # apresentação e badges
LICENSE                      # CC BY 4.0
CITATION.cff                 # metadados para citação (GitHub-recognized)
CHANGELOG.md                 # histórico de versões (Keep a Changelog)
CONTRIBUTING.md              # regras e fluxo de contribuição
CODE_OF_CONDUCT.md           # Contributor Covenant v2.1
.gitignore
.gitattributes
```

## Referências

- Camargo, B. V., & Justo, A. M. (2013). IRAMUTEQ: um software gratuito para análise de dados textuais. *Temas em Psicologia, 21*(2), 513–518. https://doi.org/10.9788/TP2013.2-16
- Halliday, M. A. K., & Matthiessen, C. M. I. M. (2014). *Halliday's introduction to functional grammar* (4th ed.). Routledge.
- Lincoln, Y. S., & Guba, E. G. (1985). *Naturalistic inquiry*. SAGE.
- Reinert, M. (1990). Alceste une méthodologie d'analyse des données textuelles et une application: Aurelia de Gérard de Nerval. *Bulletin de Méthodologie Sociologique, 26*(1), 24–54. https://doi.org/10.1177/075910639002600103
- Tracy, S. J. (2020). *Qualitative research methods: Collecting evidence, crafting analysis, communicating impact* (2nd ed.). Wiley-Blackwell.
