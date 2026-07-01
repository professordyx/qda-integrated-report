# Visualizações dos softwares qualitativos → Bibliotecas JavaScript

Este documento mapeia as visualizações típicas de ATLAS.ti, MAXQDA, NVivo e IRaMuTeQ para implementação em HTML autocontido com bibliotecas JavaScript via CDN.

---

## Bibliotecas escolhidas e justificativa

| Biblioteca | Versão | CDN | Uso primário |
|---|---|---|---|
| **ECharts** | 5.x (Apache 2.0) | `https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js` | Heatmap, treemap, sankey, graph, sunburst, parallel; responsividade nativa; ARIA/WAI |
| **echarts-wordcloud** | 2.x | `https://cdn.jsdelivr.net/npm/echarts-wordcloud@2/dist/echarts-wordcloud.min.js` | Nuvem de palavras integrada ao ECharts |
| **D3.js** | v7 | `https://d3js.org/d3.v7.min.js` | CHD/dendrograma customizado, similitude com força física, AFC ad-hoc |
| **Plotly.js** | 2.35.x | `https://cdn.plot.ly/plotly-2.35.2.min.js` | AFC interativa científica com hover detalhado e zoom |
| **Cytoscape.js** | 3.x (opcional) | `https://unpkg.com/cytoscape@3/dist/cytoscape.min.js` | Grafos grandes com layouts compound (apenas se necessário) |

ECharts é a espinha dorsal por cobrir a maioria dos casos com responsividade automática e suporte ARIA. D3 entra para o que ECharts não faz com elegância. Plotly entra quando a interatividade científica importa. Cytoscape apenas se houver muitos nós.

---

## Mapeamento por software

### IRaMuTeQ → JavaScript

**IRaMuTeQ** (Pierre Ratinaud, Université de Toulouse Jean Jaurès, LERASS; baseado em Reinert, 1990) gera:

| Visualização IRaMuTeQ | Implementação JS |
|---|---|
| Nuvem de palavras (wordcloud) | echarts-wordcloud |
| Análise de similitude (graphe de similitude) | D3-force ou ECharts graph com layout force |
| Classificação Hierárquica Descendente (CHD/Reinert) | D3 hierarchy + cluster layout (dendrograma) |
| Análise Fatorial de Correspondência (AFC) | Plotly scatter 2D ou D3 scatter |
| Especificidades por subgrupo | ECharts ou Chart.js bar chart horizontal |
| Estatísticas básicas (frequências, hapax) | Tabela HTML + bar chart |

#### Notas sobre o método Reinert

Reinert, M. (1990). Alceste, une méthodologie d'analyse des données textuelles et une application: Aurelia de Gerard de Nerval. *Bulletin de Méthodologie Sociologique*, 26(1), 24–54. https://doi.org/10.1177/075910639002600103

Camargo, B. V., & Justo, A. M. (2013). IRAMUTEQ: um software gratuito para análise de dados textuais. *Temas em Psicologia*, 21(2), 513–518. https://doi.org/10.9788/TP2013.2-16

A CHD divide o corpus em UCEs (Unidades de Contexto Elementares — ~40 palavras), constrói matriz palavras × UCEs, e por divisões binárias sucessivas com critério de qui-quadrado identifica classes lexicais maximamente diferenciadas. O dendrograma exibe as classes; cada classe é caracterizada por palavras com qui-quadrado significativo de associação.

---

### ATLAS.ti → JavaScript

**ATLAS.ti** (versão 25, Lumivero desde 12/09/2024) gera:

| Visualização ATLAS.ti | Implementação JS |
|---|---|
| Network View (códigos e relações) | Cytoscape.js ou ECharts graph |
| Code Co-Occurrence — matriz | ECharts heatmap |
| Code Co-Occurrence — Sankey | ECharts sankey ou D3-sankey |
| Code Co-Occurrence — força dirigida | D3-force ou ECharts graph |
| Word Cloud | echarts-wordcloud |
| Sankey de fluxo de codificação | ECharts sankey |

A ATLAS.ti calcula coeficiente c de co-ocorrência: c = n_co / (n_a + n_b − n_co), onde n_co é número de co-ocorrências e n_a, n_b são frequências individuais. Reportar esse índice nas legendas.

---

### MAXQDA → JavaScript

**MAXQDA** (VERBI Software) gera:

| Visualização MAXQDA | Implementação JS |
|---|---|
| Code Matrix Browser (códigos × documentos) | ECharts heatmap |
| Code Relations Browser (co-ocorrências) | ECharts heatmap simétrico |
| Code Map (similaridade entre códigos) | D3 force layout ou Plotly scatter |
| Document Map | D3 force ou MDS via Plotly |
| Document Comparison Chart | ECharts treemap multinível ou stacked bar |
| Document Portrait (faixas coloridas por código) | D3 timeline customizado |
| Codeline (sequência temporal de codificações) | Vis.js Timeline ou ECharts |
| MAXMaps (mapa conceitual) | Cytoscape.js ou D3 |
| Word Cloud, Code Cloud | echarts-wordcloud |
| Word Trends, Code Trends | ECharts line chart |

---

### NVivo → JavaScript

**NVivo** (Lumivero, versão 15.3 desde 01/12/2025; antes QSR International) gera:

| Visualização NVivo | Implementação JS |
|---|---|
| Hierarchy chart (treemap/sunburst) | ECharts treemap ou sunburst |
| Cluster Analysis (Pearson, Jaccard, Sørensen) | D3 dendrogram + heatmap matriz |
| Matrix Coding Query | ECharts heatmap |
| Sunburst Map | ECharts sunburst |
| Word Cloud | echarts-wordcloud |
| Word Tree | D3 word tree (custom) |
| Social Network Analysis | Cytoscape.js |

---

## Visualizações específicas da análise discursiva crítica

| Visualização | Origem teórica | Implementação JS |
|---|---|---|
| Matriz de transitividade (processos por trecho) | Halliday/Fairclough | ECharts heatmap |
| Matriz de modalidade (epistêmica × deôntica) | Halliday/Fairclough | ECharts heatmap ou tabela HTML estilizada |
| Rede de Formações Discursivas | Pêcheux/Orlandi | ECharts graph com clusters (FDs como compound nodes) |
| Mapa de regimes de verdade e dispositivos | Foucault | Cytoscape.js ou diagrama estático SVG |
| KWIC (Keyword in Context) | Linguística de corpus | HTML/CSS puro com tabela responsiva |
| Linha do tempo discursiva | ACD diacrônica | Vis.js Timeline ou ECharts |

---

## Boilerplate ECharts típico

```html
<div id="chart-similitude" role="img" aria-label="Grafo de similitude entre palavras-chave"
     style="width:100%; height:500px;"></div>
<p class="alt-text">Descrição alternativa: o grafo mostra que [...]</p>

<script>
const chartSim = echarts.init(document.getElementById('chart-similitude'));
chartSim.setOption({
  title: { text: 'Análise de similitude', left: 'center' },
  tooltip: {},
  series: [{
    type: 'graph',
    layout: 'force',
    force: { repulsion: 200, edgeLength: 100 },
    roam: true,
    label: { show: true, position: 'right' },
    data: [
      { name: 'inovação', symbolSize: 40, value: 28 },
      { name: 'gestão', symbolSize: 32, value: 21 },
      // ...
    ],
    links: [
      { source: 'inovação', target: 'gestão', lineStyle: { width: 3 } },
      // ...
    ],
    lineStyle: { color: 'source', curveness: 0.1 }
  }]
});
window.addEventListener('resize', () => chartSim.resize());
</script>
```

## Boilerplate D3 dendrograma para CHD

```html
<svg id="chd-dendrogram" width="100%" height="500"
     role="img" aria-label="Dendrograma da Classificação Hierárquica Descendente"></svg>
<p class="alt-text">Descrição: a CHD identificou 4 classes lexicais [...]</p>

<script>
const chdData = {
  name: "Corpus",
  children: [
    { name: "Classe 1 — Inovação aberta (32%)", children: [
      { name: "outside-in", value: 1 },
      { name: "absorptive capacity", value: 1 }
    ]},
    { name: "Classe 2 — Gestão tradicional (28%)", children: [
      { name: "hierarquia", value: 1 },
      { name: "controle", value: 1 }
    ]}
    // ...
  ]
};

const svg = d3.select("#chd-dendrogram"),
      width = svg.node().getBoundingClientRect().width,
      height = 500;
const root = d3.hierarchy(chdData);
const cluster = d3.cluster().size([height - 40, width - 200]);
cluster(root);

const g = svg.append("g").attr("transform", "translate(40,20)");
g.selectAll("path")
  .data(root.links())
  .enter().append("path")
  .attr("d", d3.linkHorizontal().x(d => d.y).y(d => d.x))
  .attr("fill", "none").attr("stroke", "var(--c-axis)").attr("stroke-width", 1.5);

g.selectAll("circle")
  .data(root.descendants())
  .enter().append("circle")
  .attr("cx", d => d.y).attr("cy", d => d.x)
  .attr("r", 4).attr("fill", "var(--c-primary)");

g.selectAll("text")
  .data(root.descendants())
  .enter().append("text")
  .attr("x", d => d.y + 8).attr("y", d => d.x + 4)
  .attr("font-size", "12px").attr("fill", "var(--c-text)")
  .text(d => d.data.name);
</script>
```

---

## Limites e cuidados

- **Word clouds são fracas estatisticamente.** O D3 Graph Gallery (d3-graph-gallery.com/wordcloud.html) afirma que wordclouds devem ser evitadas em favor de lollipop ou bar plots. Manter no relatório como elemento ilustrativo apenas, não como leitura primária.
- **Krippendorff's α e Cohen's κ assumem coding aleatório intencional.** Zhao et al. (2024, arXiv:2410.05291) discutem paradoxos. Reportar percent agreement junto.
- **CHD requer corpus mínimo.** O método Reinert pressupõe corpus com pelo menos algumas centenas de UCEs (~10.000–20.000 palavras). Em corpus menor, sinalizar que se trata de simulação ilustrativa.
- **Simulação ≠ execução real.** Esta skill simula conceitualmente as análises a partir do corpus. Para publicação acadêmica de alto rigor, recomendar ao usuário rodar IRaMuTeQ e/ou MAXQDA em paralelo e confrontar resultados.

---

## URLs oficiais para referência cruzada

- ECharts: https://echarts.apache.org/en/index.html
- D3.js: https://d3js.org/
- Plotly.js: https://plotly.com/javascript/
- Cytoscape.js: https://js.cytoscape.org/
- IRaMuTeQ: http://www.iramuteq.org/
- ATLAS.ti: https://atlasti.com/
- MAXQDA: https://www.maxqda.com/
- NVivo (Lumivero): https://lumivero.com/products/nvivo/
