# Fundamentos metodológicos

Este documento consolida o fundamento teórico das três camadas
analíticas mobilizadas pela skill. A discussão detalhada de cada
tradição está em `qda-integrated-report/references/`.

## Princípio orientador

A skill assume que **análise qualitativa integrada não é fusão de
métodos**, e sim **coexistência crítica** de tradições que iluminam
diferentes dimensões do mesmo corpus. Cada camada declara sua
tradição; cada inferência aponta seu fundamento.

## Camada 1 — Estatística textual lexicográfica

### Reinert (1990) e a Classificação Hierárquica Descendente

O método Reinert (Reinert, 1990, p. 24–54) parte do postulado de que
o léxico de um corpus é organizado em "mundos lexicais" — classes de
palavras que co-ocorrem sistematicamente e configuram "topoi"
discursivos distintos.

O algoritmo original (implementado no Alceste; hoje também no
IRaMuTeQ, Camargo & Justo, 2013, p. 513–518) segmenta o corpus em
Unidades de Contexto Elementares (UCEs) de aproximadamente 40
palavras e aplica classificação binária iterativa via cálculo de
qui-quadrado sobre a tabela cruzada UCEs × formas lexicais.

**Uso pela skill**: a CHD é reproduzida conceitualmente. Léxicos
característicos por classe são derivados de fundamentação teórica
prévia, não iterativamente. Este *caveat* é declarado
explicitamente no relatório.

### Análise de similitude

Grafo de co-ocorrência lexical em janela definida (turno completo
ou n-grama). Nós dimensionados por frequência; arestas por
coeficiente de Jaccard ou cosseno. Permite identificar núcleos
semânticos densos.

## Camada 2 — Codificação axial e seletiva

### Três tradições distintas de análise de conteúdo

**Bardin (2016)**. Objeto epistemológico: as **condições de produção
e recepção** do discurso. A análise de conteúdo bardiniana busca
inferências sobre quem produziu o texto e para quem, em que
contexto, com que intenção. Categorização é a posteriori (indutiva),
seguindo procedimento sistemático: pré-análise, exploração do
material, tratamento dos resultados.

**Krippendorff (2018)**. Objeto epistemológico: **replicabilidade**
da leitura. A análise deve ser passível de execução por outro
codificador com o mesmo material e produzir resultados equivalentes.
Impõe: unitização explícita, definições operacionais claras,
cálculo de α de Krippendorff para pares de codificadores.

**Mayring (2014)**. Objeto epistemológico: articulação entre
**indução e dedução**. Duas variantes:

- *Formação indutiva de categorias* — categorias emergem do
  material via critério de seleção; iteração após 30% do corpus;
  revisão; aplicação ao restante.
- *Aplicação dedutiva de categorias* — categorias derivadas de
  teoria prévia são aplicadas ao material com definições
  operacionais claras.

A skill obriga que cada bloco de codificação declare qual
tradição está sendo mobilizada. Fundir Bardin com Krippendorff (ou
com Mayring) resulta em objeto epistemológico impreciso.

## Camada 3 — Análise crítica do discurso

### Três tradições mantidas em subseções separadas

**Pêcheux/Orlandi**. Objeto epistemológico: o discurso como
articulação entre língua, história e ideologia. Conceitos-chave:

- **Formação discursiva (FD)** — sistema que determina o que pode
  e deve ser dito de uma posição-sujeito dada em uma conjuntura
  dada.
- **Condições de produção** — lugar social e conjuntura em que o
  discurso é produzido.
- **Interdiscurso** — memória discursiva; enunciados anteriores
  que ressoam sem serem explicitamente citados.
- **Paráfrase e polissemia** — paráfrase estabiliza sentido;
  polissemia introduz deslocamento e equívoco.
- **Posição-sujeito** — não é o falante empírico; é a posição no
  interior da FD de onde o discurso é produzido.

**Fairclough/Wodak/van Dijk**. Objeto epistemológico: relações
entre texto, prática discursiva e prática social. Modelo
tridimensional (Fairclough, 2003, p. 21–25):

- **Análise textual** — transitividade (processos materiais,
  mentais, relacionais, comportamentais, verbais, existenciais,
  seguindo Halliday & Matthiessen, 2014); modalidade (epistêmica
  e deôntica); coesão; nominalizações; voz passiva.
- **Análise da prática discursiva** — gêneros textuais, estilos,
  intertextualidade, interdiscursividade.
- **Análise da prática social** — ideologia, hegemonia, relações
  de poder (Wodak & Meyer, 2001).

**Foucault**. Objeto epistemológico: o discurso como sistema de
enunciados que constituem seus objetos. Conceitos-chave (Foucault,
2008; 1996):

- **Enunciado** — não é frase nem proposição; é função de
  existência de signos que remete a um referencial, um
  posicionamento subjetivo, um domínio associado e uma
  materialidade.
- **Formação discursiva** — sistema de dispersão que agrupa
  enunciados por regras de formação.
- **Regime de verdade** — conjunto de procedimentos que produz,
  regulamenta, distribui e faz circular enunciados como
  verdadeiros.
- **Dispositivo** — rede que articula discursos, instituições,
  arranjos arquitetônicos, leis, medidas administrativas.
- **Ordem do discurso** — procedimentos de controle: interdição,
  separação, vontade de verdade, comentário, autor, disciplina,
  ritual (Foucault, 1996).

## Por que as tradições não são fusíveis

Cada tradição responde a uma pergunta epistemológica diferente:

- **Pêcheux** pergunta: *de que posição ideológica se enuncia?*
- **Fairclough** pergunta: *como o texto realiza relações de
  poder?*
- **Foucault** pergunta: *que regime de verdade torna esses
  enunciados possíveis?*

Fundir as três produz uma análise falsamente sintética que apaga
tensões produtivas entre as tradições. A skill preserva a
coexistência crítica: cada subseção da Camada 3 apresenta a
análise segundo uma tradição; a síntese integradora (Passo 6)
articula convergências e divergências.

## Diferenciação entre análise de conteúdo e análise de discurso

Uma confusão frequente na literatura de gestão e ciências sociais
aplicadas é o uso indistinto de "análise de conteúdo" e "análise
de discurso". A skill mantém a distinção conforme Rocha & Deusdará
(2005): a análise de conteúdo lê o texto **através** dele (para
inferir sobre o emissor, o receptor, o contexto), enquanto a análise
de discurso lê o texto **como** discurso (fenômeno linguístico com
efeitos ideológicos, de poder, de verdade próprios).

## Referências

- Bardin, L. (2016). *Análise de conteúdo* (L. A. Reto & A. Pinheiro, Trads.). Edições 70. (Obra original publicada em 1977)
- Camargo, B. V., & Justo, A. M. (2013). IRAMUTEQ: um software gratuito para análise de dados textuais. *Temas em Psicologia, 21*(2), 513–518. https://doi.org/10.9788/TP2013.2-16
- Fairclough, N. (2003). *Analysing discourse: Textual analysis for social research*. Routledge.
- Foucault, M. (1996). *A ordem do discurso: aula inaugural no Collège de France, pronunciada em 2 de dezembro de 1970* (L. F. A. Sampaio, Trad.). Edições Loyola. (Obra original publicada em 1971)
- Foucault, M. (2008). *A arqueologia do saber* (L. F. B. Neves, Trad., 8ª ed.). Forense Universitária. (Obra original publicada em 1969)
- Halliday, M. A. K., & Matthiessen, C. M. I. M. (2014). *Halliday's introduction to functional grammar* (4th ed.). Routledge.
- Krippendorff, K. (2018). *Content analysis: An introduction to its methodology* (4th ed.). SAGE.
- Mayring, P. (2014). *Qualitative content analysis: Theoretical foundation, basic procedures and software solution*. Klagenfurt. http://nbn-resolving.de/urn:nbn:de:0168-ssoar-395173
- Orlandi, E. P. (2005). *Análise de discurso: princípios e procedimentos* (5ª ed.). Pontes.
- Pêcheux, M. (1995). *Semântica e discurso: uma crítica à afirmação do óbvio* (E. P. Orlandi et al., Trads.). Editora da Unicamp. (Obra original publicada em 1975)
- Reinert, M. (1990). Alceste une méthodologie d'analyse des données textuelles et une application: Aurelia de Gérard de Nerval. *Bulletin de Méthodologie Sociologique, 26*(1), 24–54. https://doi.org/10.1177/075910639002600103
- Rocha, D., & Deusdará, B. (2005). Análise de conteúdo e análise do discurso: aproximações e afastamentos na (re)construção de uma trajetória. *ALEA: Estudos Neolatinos, 7*(2), 305–322. https://doi.org/10.1590/S1517-106X2005000200010
- Wodak, R., & Meyer, M. (Eds.). (2001). *Methods of critical discourse analysis*. SAGE. https://doi.org/10.4135/9780857028020
