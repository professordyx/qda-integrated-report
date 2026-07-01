---
name: qda-integrated-report
description: Gera relatório HTML único, responsivo, WCAG 2.1 AA integrando análise de conteúdo (Bardin, Krippendorff, Mayring) e análise de discurso (Pêcheux, Fairclough, Foucault) a partir de transcrições de entrevistas individuais ou grupos focais. Simula visualizações de IRaMuTeQ (nuvem, similitude, CHD Reinert, AFC), ATLAS.ti/MAXQDA/NVivo (heatmap, Sankey, mapa conceitual) e ACD (transitividade, modalidade, redes de FDs). Use sempre que o usuário pedir "análise de conteúdo", "análise de discurso", "análise qualitativa", "relatório qualitativo em HTML", "simular IRaMuTeQ/ATLAS.ti/MAXQDA", "codificação axial", "CHD Reinert", "análise crítica do discurso", "formações discursivas", "transitividade e modalidade", "análise textual de grupo focal", "dashboard qualitativo", ou variação que envolva analisar transcrição e gerar saída visual integrada. Pergunta finalidade (acadêmica, consultiva ou didática) antes. Funciona em PT/ES/EN. Saída em HTML único com D3, ECharts, Plotly via CDN e APA 7.
license: CC BY 4.0 — Diocélio Dornela Goulart, 2026. Ver LICENSE.
version: 2.0.0-metodologia
author: Diocélio Dornela Goulart
author_url: https://dioceliogoulart.com.br
---

<!--
Changelog · versão 2 (julho/2026)

Revisão derivada da sessão de aplicação em grupo focal executivo (maio/2026), com
adições agnósticas quanto ao tema empírico da pesquisa, para preservar a
generalidade da skill em qualquer campo (saúde, educação, política pública,
gestão, sociologia, comunicação, etc.).

Blocos alterados:
  · Passo 2 — nomenclatura padronizada de pseudonimização e glossário de
    variantes lexicais para transcrições multilíngues automáticas.
  · Passo 3 — marcação obrigatória [reprodução conceitual] nas figuras da
    Camada 1 quando IRaMuTeQ ou equivalente não foi executado.
  · Passo 7 — recomendação metodológica reflexiva ao pesquisador-participante
    quando o moderador é também autor do relatório.
  · Passo 8 — bibliotecas de visualização carregadas sob demanda; bloco
    bilíngue paralelo (PT/ES) para finalidade B; cartões de recomendação por
    entidade analisada com horizontes 90 dias / 12 meses / 36 meses em
    finalidade B.
  · Restrições absolutas — inclusão de dois itens complementares.
-->

# QDA Integrated Report

Skill de análise qualitativa que gera um relatório HTML único, autocontido e responsivo combinando três camadas analíticas inspiradas nos principais softwares do campo:

1. **Camada lexicográfica** (à la IRaMuTeQ) — frequências, especificidades, análise de similitude, Classificação Hierárquica Descendente método Reinert, Análise Fatorial de Correspondência.
2. **Camada de codificação** (à la ATLAS.ti, MAXQDA, NVivo) — codificação aberta/axial/seletiva, mapas conceituais, heatmaps código × documento, Sankey de co-ocorrências.
3. **Camada discursiva crítica** — análise de discurso com diferenciação explícita entre as tradições de Pêcheux/Orlandi, Fairclough/Wodak/van Dijk e Foucault.

A diferenciação epistemológica é obrigatória: cada inferência deve declarar a tradição mobilizada. O HTML segue WCAG 2.1 AA (contraste ≥ 4.5:1 para texto, ≥ 3:1 para gráficos), tipografia legível em telas e paleta vibrante mas academicamente sóbria.

---

## Quando usar este skill

Disparar este skill quando o usuário:

- Envia transcrição de entrevista individual, grupo focal, focus group, entrevista narrativa ou semiestruturada e pede análise.
- Solicita "análise de conteúdo", "análise de discurso", "análise qualitativa", "relatório qualitativo", "codificação", "categorização", "análise temática", "ACD/ADC", "AD francesa", "análise foucaultiana".
- Pede para "simular IRaMuTeQ", "simular ATLAS.ti", "simular MAXQDA", "simular NVivo", ou variações como "rodar uma CHD", "fazer uma análise de similitude", "gerar nuvem de palavras com análise".
- Quer "relatório visual de entrevista", "dashboard qualitativo", "HTML analítico", "relatório responsivo de pesquisa qualitativa".
- Anexa arquivo (.txt, .docx, .pdf) com transcrição e pede análise integrada.

Não usar quando:
- O pedido é apenas resumo/síntese textual de entrevista sem análise metodológica (responder em prosa direta).
- O formato pedido é Word/PDF puro sem visualizações (usar `docx` ou `pdf` skill).
- O usuário já rodou IRaMuTeQ/ATLAS.ti e só quer interpretação dos outputs (responder analiticamente sem gerar HTML).

---

## Workflow

### Passo 1 — Etapa interativa de finalidade

**Antes de qualquer análise, perguntar ao usuário** (em PT por padrão; ES ou EN se o usuário escreve nessas línguas):

> Antes de gerar o relatório, preciso saber a finalidade do entregável. Escolha uma:
>
> **(A) Apêndice metodológico de tese ou artigo acadêmico** — máximo rigor metodológico, citações APA 7 completas, profundidade epistemológica, glossário técnico, autoavaliação metodológica.
>
> **(B) Entrega consultiva corporativa** — linguagem executiva, foco em insights acionáveis, visualizações de impacto, sumário executivo proeminente, recomendações práticas.
>
> **(C) Material didático para ensino de métodos qualitativos** — exemplos comentados passo a passo, glossário expandido, tom pedagógico, anotações sobre decisões metodológicas.
>
> Responda apenas com A, B ou C. Indique também: (1) idioma do entregável (PT/ES/EN); (2) tipo de transcrição (entrevista individual, grupo focal, múltiplas entrevistas); (3) requisitos adicionais.

Aguardar resposta. Não prosseguir sem essa definição. Ela condiciona profundidade analítica, ordem das seções, tom da escrita e nível de detalhamento das visualizações.

Se o usuário não anexou ainda a transcrição, pedir nesta mesma etapa.

### Passo 2 — Auditoria preparatória da transcrição

Ao receber a transcrição:

1. **Verificar formato**: identificar marcação de turnos (E:/P:, Entrevistador/Entrevistado, P1/P2 em grupos focais, timestamps).
2. **Anonimização e nomenclatura de pseudonimização**: confirmar com o usuário se há dados pessoais identificáveis (nomes próprios, organizações, locais específicos, cargos identificáveis) e se devem ser substituídos por pseudônimos. Documentar a decisão. Aplicar convenção padronizada:
   - **Pessoas individuais** em entrevista ou grupo focal: `Moderador` (ou `Entrevistador`) para quem conduz, `Participante-1 ... Participante-N` para os demais sujeitos.
   - **Organizações ou instituições** em corpus corporativo, comunitário, escolar ou governamental: `Org-A ... Org-N` (ordem alfabética por ordem de aparição no corpus).
   - **Locais, produtos ou nomes próprios sensíveis**: substituir por indicador funcional (por exemplo, "cidade-sede", "produto-âncora"), documentando cada substituição.
   
   A convenção segue Tracy (2020) sobre ética em pesquisa qualitativa e substitui rotulações opacas (P1, P2) por rotulações mais informativas quando o gênero de análise as pede.
3. **Quantificar o corpus**: número total de turnos, palavras, falantes, duração estimada, número de organizações ou casos representados.
4. **Segmentação inicial**: dividir em unidades de contexto elementares (UCEs no léxico Reinert) — segmentos de ~40 palavras ou turnos completos.
5. **Glossário de variantes lexicais em corpus multilíngue automatizado**: quando a transcrição vem de ferramenta *speech-to-text* aplicada a fala plurilíngue (contextos latino-americanos com heteroglossia PT-ES, europeus com PT-ES-EN, etc.), catalogar as substituições sistemáticas antes da Camada 1. Cada entrada do glossário registra: forma observada no corpus → origem provável (STT *mishearing*, empréstimo lexical, code-switching) → forma normalizada na língua-alvo do relatório → equivalente na segunda língua → tipo (termo conceitual, termo técnico, marcador modal, nome próprio). Exemplos observados em prática: "instrução criativa" ← "destrucción creativa"; "inversão" ← "inversión" (= investimento); "cremos que" ← "creemos que" (= acreditamos que). O glossário é publicado como seção do relatório e permite auditoria reversa da normalização aplicada. Preservar o texto bruto para uso na Camada 3.

Se o corpus exceder ~100 mil tokens, alertar o usuário e propor recortes (entrevistas mais relevantes ou seções temáticas) antes de prosseguir.

### Passo 3 — Camada 1: Estatística textual lexicográfica (à la IRaMuTeQ)

Computar conceitualmente sobre a transcrição:

- **Estatísticas básicas**: número de ocorrências, formas distintas, hapax, lemas, riqueza vocabular (TTR — type-token ratio).
- **Frequências ponderadas**: top 30–50 palavras de conteúdo (excluir stopwords; manter substantivos, verbos, adjetivos, advérbios).
- **Especificidades**: palavras sobrerrepresentadas em cada subgrupo (por falante em grupo focal; por seção temática em entrevista individual); usar qui-quadrado conceitual com indicação do nível de associação.
- **Análise de similitude**: grafo de co-ocorrência das palavras-chave; nós dimensionados por frequência, arestas por força de coocorrência (índice de cosseno ou Jaccard).
- **Classificação Hierárquica Descendente (CHD) método Reinert** (Reinert, 1990): identificar 3–6 classes lexicais; nomear cada classe pelo léxico característico; reportar o percentual de UCEs classificadas.
- **Análise Fatorial de Correspondência (AFC)**: projetar palavras e classes em scatter 2D dos dois primeiros eixos.

Toda inferência declara: "Seguindo a abordagem lexicográfica de Reinert (1990) operacionalizada no IRaMuTeQ (Camargo & Justo, 2013), [...]"

**Marcação obrigatória de reprodução conceitual.** Quando os procedimentos IRaMuTeQ (nuvem, similitude, CHD, AFC) são operados manualmente por inspeção sistemática do corpus, sem execução no *software* dedicado, incluir a marcação `[reprodução conceitual]` na legenda de cada figura da Camada 1. A marcação torna transparente ao leitor que os coeficientes reportados (percentual de UCEs classificadas, variância acumulada nos eixos fatoriais, limiar de coocorrência) foram estimados por procedimento reprodutível mas não formal, e sinaliza a recomendação de execução em software dedicado antes de submissão a periódico acadêmico. A marcação é dispensável apenas quando o usuário confirma execução prévia no IRaMuTeQ e fornece os *outputs* originais como base para a interpretação. Ver também `references/software_visualizations.md`, seção *Limites e cuidados*.

### Passo 4 — Camada 2: Codificação axial e seletiva (à la ATLAS.ti, MAXQDA, NVivo)

Aplicar a abordagem da Teoria Fundamentada nos Dados (Strauss & Corbin, 1998) ou da análise de conteúdo segundo a tradição escolhida:

- **Codificação aberta**: identificar 15–40 códigos in vivo e analíticos; cada código com definição operacional curta e exemplo (linha da transcrição).
- **Codificação axial**: agrupar códigos em 4–8 categorias; declarar relações (causa, contexto, condição interveniente, estratégia, consequência).
- **Codificação seletiva**: identificar 1–3 categorias centrais que articulam o fenômeno.

**Diferenciação epistemológica explícita** — cada bloco analítico declara a tradição da análise de conteúdo mobilizada:
- *Bardin (2016)* — quando o foco é inferência sobre as condições de produção/recepção; categorias temáticas a posteriori; exploração sistemática do material.
- *Krippendorff (2018)* — quando o foco é replicabilidade; reportar α de Krippendorff ou pelo menos percent agreement como exigência metodológica; unitização explícita.
- *Mayring (2014)* — quando há formação indutiva de categorias seguindo procedimento iterativo, ou aplicação dedutiva de categorias derivadas de teoria prévia.

### Passo 5 — Camada 3: Análise crítica do discurso

Subdividir em três blocos com **diferenciação epistemológica obrigatória**:

**5.1 Linha francesa (Pêcheux/Orlandi)**
- Mapear formações discursivas (FDs) presentes.
- Identificar condições de produção do discurso (lugares sociais, conjuntura).
- Analisar interdiscurso (memória discursiva): que enunciados anteriores ressoam?
- Localizar relações de paráfrase (estabilização do sentido) e polissemia (deslocamento, equívoco).
- Discutir posições-sujeito e relação com formações ideológicas.

**5.2 Linha anglo-saxã crítica (Fairclough/Wodak/van Dijk)**
- Aplicar o modelo tridimensional de Fairclough (texto / prática discursiva / prática social).
- Análise textual: transitividade (processos materiais, mentais, relacionais, comportamentais, verbais, existenciais — Halliday & Matthiessen, 2014); modalidade (epistêmica e deôntica); coesão; nominalizações; voz passiva.
- Análise da prática discursiva: gêneros, estilos, intertextualidade, interdiscursividade.
- Análise da prática social: ideologia, hegemonia, relações de poder (Wodak & Meyer, 2001; van Dijk, 2008).

**5.3 Linha foucaultiana**
- Identificar enunciados (não confundir com frases).
- Mapear a formação discursiva como sistema de dispersão.
- Discutir regimes de verdade e dispositivos.
- Aplicar princípios da Ordem do Discurso (Foucault, 1996): interdição, separação, vontade de verdade, raridade, descontinuidade.

### Passo 6 — Síntese integradora

Construir uma seção que articula explicitamente o que cada camada revela e onde elas convergem ou divergem. Resistir à tentação de fundir as tradições — explicitar a coexistência. Por exemplo: "A CHD identificou a classe X como dominante (62% das UCEs), o que ressoa com a categoria axial Y derivada via Mayring (2014); na leitura de Pêcheux (1995), porém, esses mesmos enunciados se filiariam à FD Z, evidenciando uma posição-sujeito que a análise de conteúdo classifica como neutra."

### Passo 7 — Limitações e ceticismo epistemológico

Listar obrigatoriamente:
- 5 limitações metodológicas concretas (tamanho do corpus, escopo, viés de codificação solo, ausência de triangulação intercodificadores, tradução, etc.).
- 3 fontes de viés interpretativo (posição do pesquisador, contexto de produção da entrevista, recorte temporal).
- Recomendações de validação adicional (rodar IRaMuTeQ real para confronto, codificação por segundo pesquisador, *member checking*).

**Nota reflexiva ao pesquisador-participante.** Quando o moderador da sessão ou entrevistador do corpus é também o pesquisador que produz o relatório (situação recorrente em pesquisa-ação, pesquisa docente e consultoria acadêmica), incluir bloco reflexivo específico ao final do Passo 7 com três elementos: (i) reconhecimento explícito da dupla posição enunciativa (educador-pesquisador, consultor-pesquisador, prático-pesquisador) como fonte adicional de viés interpretativo; (ii) descrição de mecanismos de mitigação já adotados no desenho da sessão (roteiro semiestruturado, presença de observador externo, gravação para conferência); (iii) proposta de protocolo aprimorado para sessões futuras que reduza o efeito documentado, com pelo menos uma ação executável (por exemplo, devolução estruturada aos participantes com compromissos quantificáveis, codificação independente por segundo pesquisador, *audit trail* documentado). A nota reflexiva não substitui a discussão convencional de viés, e sim a complementa quando a dupla posição está presente. Ver Lincoln & Guba (1985) sobre confirmabilidade e Tracy (2020) sobre sinceridade metodológica.

### Passo 8 — Construção do HTML

Usar o template em `assets/html_template.html` como esqueleto. **Carregar bibliotecas de visualização sob demanda**, para reduzir peso do HTML entregue:

- **ECharts 5** — carregar sempre. `https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js`.
- **echarts-wordcloud 2** — carregar sempre que a Camada 1 for produzida. `https://cdn.jsdelivr.net/npm/echarts-wordcloud@2/dist/echarts-wordcloud.min.js`.
- **Cytoscape.js 3** — carregar quando o relatório inclui mapa conceitual, rede de formações discursivas ou grafo de similitude com mais de 20 nós. `https://cdn.jsdelivr.net/npm/cytoscape@3/dist/cytoscape.min.js`. Cytoscape deixa de ser opcional e passa a ser primeira escolha para grafos com clusters visuais nomeados.
- **D3.js v7** — carregar apenas se o dendrograma da CHD ou uma visualização científica não coberta por ECharts for produzida. `https://d3js.org/d3.v7.min.js`.
- **Plotly.js** — carregar apenas se a interatividade científica de scatter/AFC (hover detalhado com metadados, exportação SVG configurável) for requisito do usuário. `https://cdn.plot.ly/plotly-2.35.2.min.js`. Em finalidade B (consultiva), Plotly em geral é dispensável; ECharts scatter cobre o caso.

Aplicar a paleta WCAG AA definida em `assets/color_palette.css`. Tipografia padrão: Inter ou IBM Plex Sans para corpo (16–18 px, *line-height* 1.5–1.6), IBM Plex Serif para citações longas, IBM Plex Mono para códigos e legendas técnicas. Para entregas consultivas com identidade editorial mais expressiva, considerar Fraunces (fonte variável com eixos `opsz` e `SOFT`) como fonte de *display*, mantendo IBM Plex Sans/Serif/Mono nas demais funções. Largura de coluna de texto: 65–75 caracteres.

Estrutura de seções no HTML:

1. **Cabeçalho e sumário executivo** (3 bullets-chave). Em finalidade B, cada *bullet* pode incluir versão paralela em segunda língua.
2. **Apresentação metodológica** com diferenciação epistemológica das tradições mobilizadas.
3. **Camada 1 — Estatística textual** (nuvem de palavras → bar chart de especificidades → grafo de similitude → dendrograma da CHD → scatter da AFC). Cada visualização tem título, fonte (linhas do corpus), legenda alternativa em texto. Marcação `[reprodução conceitual]` conforme Passo 3.
4. **Camada 2 — Codificação** (lista de códigos com definições → mapa conceitual → heatmap código × documento/seção → Sankey de co-ocorrências).
5. **Camada 3 — Análise discursiva** (subdividida em três blocos: Pêcheux, Fairclough, Foucault; com matriz de transitividade/modalidade e rede de FDs).
6. **Síntese integradora**. Em finalidade B com público multilíngue, a proposição central pode ser apresentada em bloco bilíngue paralelo (ver componente abaixo).
7. **Recomendações consultivas** (apenas em finalidade B). Estruturar como cartões por entidade analisada (organização, comunidade, escola, unidade de saúde, ator político, etc.), cada cartão com diagnóstico discursivo derivado das camadas 1-3 e três horizontes temporais de ação: 90 dias, 12 meses, 36 meses. Em corpus com pesquisador-participante, incluir cartão adicional de recomendação metodológica reflexiva ao próprio pesquisador (ver Passo 7). Para entregas multilíngues, adicionar síntese em segunda língua ao final de cada cartão.
8. **Limitações e ceticismo epistemológico**.
9. **Glossário de variantes lexicais** (apenas se aplicado no Passo 2, item 5).
10. **Referências em APA 7**.

**Componente reutilizável — bloco bilíngue paralelo.** Em finalidade B com público multilíngue, empregar estrutura em duas colunas (`display: grid; grid-template-columns: 1fr 1fr;`) com tag de língua no topo de cada coluna. Aplicar em: proposição central da síntese integradora; *bullets* do sumário executivo; síntese ao final de cada cartão de recomendação. As duas versões devem ser traduções recíprocas, não paráfrases. O bloco colapsa para uma coluna em viewport inferior a 768 px.

**Componente reutilizável — cartão de recomendação por entidade.** Estrutura: `grid-template-columns: 110px 1fr` no *desktop*, colapsando para coluna única no *mobile*. Cabeçalho esquerdo com tag (`Org-A`, `Comunidade 1`, etc.), nome pseudonimizado em fonte de *display* e setor ou identificador funcional. Corpo direito com título do diagnóstico (uma frase), parágrafo curto de leitura discursiva, e três sub-blocos de ação (90 dias, 12 meses, 36 meses) em grade adaptativa. Rodapé com síntese em segunda língua quando aplicável. A borda esquerda usa cor distinta por entidade (variáveis CSS `--c-org-A ... --c-org-N`), o que auxilia leitura rápida em documento longo.

### Passo 9 — Verificações finais antes de entregar

Antes de produzir o HTML, executar autoavaliação contra os critérios em `references/quality_criteria.md`:

- Toda inferência declara a tradição mobilizada.
- Toda citação APA 7 inclui DOI ou ISBN quando disponível; sinalizar `[verificação pendente]` qualquer fonte não confirmada.
- Toda visualização tem título, fonte e descrição alternativa textual.
- Ausência dos padrões textuais proibidos: travessões/em-dashes (uso máximo 1 por parágrafo longo, e apenas se vírgula/parênteses/dois-pontos comprometeriam a clareza); "not only... but also..." e variantes; tríades retóricas (a, b, e c) como reflexo automático; gerúndios/particípios de fechamento ("considerando...", "tendo em vista...", "destacando que..."); adjetivos de ênfase vazios ("crucial", "fundamental", "essencial", "vital", "indispensável", "chave") sem justificação empírica no mesmo parágrafo; metáforas poéticas em texto argumentativo; transições genéricas ("portanto", "assim", "deste modo") sem nexo lógico demonstrável.
- Acessibilidade WCAG 2.1 AA: contraste verificado, navegação por teclado, ARIA labels nos gráficos, alternativa textual.
- Rastreabilidade: cada código aponta para linhas específicas da transcrição.

### Passo 10 — Entrega

Salvar o HTML em `/mnt/user-data/outputs/qda_relatorio_<finalidade>_<data>.html` e apresentar ao usuário com `present_files`. Acompanhar com nota curta resumindo as três camadas e o resultado da autoavaliação metodológica.

---

## Referências e materiais auxiliares

Esta skill consulta os seguintes arquivos quando necessário (ler sob demanda, não tudo de uma vez):

- `references/content_analysis_traditions.md` — Bardin, Krippendorff, Mayring com epistemologia, procedimentos e citações APA 7.
- `references/discourse_analysis_traditions.md` — Pêcheux/Orlandi, Fairclough/Wodak/van Dijk, Foucault com conceitos-chave e citações APA 7.
- `references/software_visualizations.md` — funcionalidades de ATLAS.ti, MAXQDA, NVivo, IRaMuTeQ mapeadas para bibliotecas JavaScript (D3, ECharts, Plotly, Cytoscape).
- `references/design_principles.md` — Tufte, Few, Cairo, WCAG 2.1 AA, tipografia científica, paletas acessíveis.
- `references/quality_criteria.md` — checklist de autoavaliação obrigatória.
- `references/apa7_master_references.md` — lista mestra de referências verificáveis para inserção no HTML.
- `assets/html_template.html` — esqueleto base do relatório com slots para conteúdo.
- `assets/color_palette.css` — variáveis CSS com paleta WCAG AA.
- `assets/transcript_input_template.txt` — formato esperado de entrada.
- `scripts/wcag_contrast_check.py` — utilitário para verificar contraste de cores antes da entrega.

---

## Restrições absolutas

- Nunca fabricar referências. Quando uma fonte é citada, ela deve existir e o DOI/ISBN deve corresponder. Em caso de dúvida, marcar com `[verificação pendente]` e oferecer ao usuário alternativa verificável.
- Nunca fundir as três tradições da análise de discurso. Pêcheux, Fairclough e Foucault têm objetos diferentes; o relatório precisa explicitar isso.
- Nunca usar word cloud como elemento inferencial principal — apenas ilustrativo. Bar chart ou lollipop plot é a leitura primária para frequências.
- Nunca exceder 1 travessão (em-dash) por parágrafo longo, e apenas quando vírgula, parênteses ou dois-pontos comprometeriam a clareza.
- Nunca usar adjetivos de ênfase vazios sem justificação empírica no mesmo parágrafo.
- Nunca anunciar conclusões antes da apresentação das evidências em contextos analíticos ou pedagógicos.
- Toda generalidade deve vir acompanhada de exemplo concreto, dado, fonte verificável ou citação. Quando não houver evidência, escrever literalmente: "Não é possível afirmar com os dados disponíveis."
- Em revisão estritamente gramatical, restringir-se a ortografia, pontuação, concordância, tempo verbal e sintaxe. Não reorganizar, não substituir sinônimos, não reformular.
- Nunca omitir a marcação `[reprodução conceitual]` nas figuras da Camada 1 quando o *software* dedicado (IRaMuTeQ ou equivalente) não foi executado no corpus. O leitor precisa saber que os coeficientes reportados são estimativas reprodutíveis por procedimento sistemático, mas não formais.
- Nunca alterar a convenção de pseudonimização (Passo 2, item 2) sem confirmação explícita do usuário. A convenção assegura rastreabilidade cruzada entre as três camadas e entre relatórios de sessões distintas do mesmo projeto.
