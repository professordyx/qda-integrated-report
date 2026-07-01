# FAQ — Perguntas frequentes

## Sobre uso

### A skill substitui o IRaMuTeQ, ATLAS.ti, MAXQDA ou NVivo?

Não. A skill **simula conceitualmente** essas ferramentas para produzir
um relatório integrado com rigor metodológico. Para publicação em
periódicos A1 ou análises com peso decisório, execute em software
dedicado e confronte com o output da skill. A seção de "Limitações" do
relatório declara explicitamente esse *caveat*, e a partir da
v2.0.0-metodologia toda figura da Camada 1 recebe a marcação
`[reprodução conceitual]` quando o software real não foi executado.

### Posso usar a skill para pesquisa acadêmica publicável?

Sim, para:

- **Apêndice metodológico** de tese, dissertação ou artigo, quando a
  análise principal é qualitativa e a skill produz um resumo ilustrado
  das inferências.
- **Análise exploratória** que fundamenta hipóteses de trabalho.
- **Material didático** para ensino.

Para a **análise principal de tese A1**, complemente com execução em
software dedicado. A skill é ferramenta de apoio, não substituto da
análise cuidadosa do pesquisador.

### Meu corpus tem 200.000 palavras. A skill dá conta?

Corpora acima de 100.000 tokens exigem recortes. A skill sugerirá duas
estratégias:

1. Recorte por seções temáticas.
2. Análise sequencial por lote com síntese final.

A execução direta sobre corpora muito grandes compromete a precisão da
leitura conceitual e produz relatórios superficiais.

### Posso alterar a paleta de cores?

Sim. A skill aplica por padrão a paleta WCAG AA definida em
`assets/color_palette.css`. Para paleta customizada, forneça um arquivo
CSS próprio; a skill aplicará mantendo a conformidade WCAG.

### A skill funciona em outros idiomas além de PT/ES/EN?

Atualmente não com qualidade completa. Para adicionar suporte a um
novo idioma, é necessário:

- Lista de stopwords no idioma.
- Regras de lematização/stemming.
- Referências APA 7 adaptadas ao idioma-alvo (para citações no corpo
  do relatório).
- Tradução das seções fixas do template HTML.

Contribuições nesta direção são bem-vindas via PR.

### Como funciona o glossário de variantes lexicais em corpus multilíngue?

Se sua transcrição vem de STT (*speech-to-text*) aplicada a fala
plurilíngue (contextos PT-ES ou PT-ES-EN), a skill cataloga
substituições sistemáticas antes da Camada 1 e as publica como seção
do relatório. Isso permite auditoria reversa da normalização
aplicada. Ver Guia de uso, seção 4.1.

### O que é a "nota reflexiva ao pesquisador-participante"?

Quando o moderador da sessão coincide com o pesquisador que produz o
relatório (situação frequente em pesquisa-ação, pesquisa docente e
consultoria acadêmica), a skill adiciona ao Passo 7 um bloco reflexivo
com três elementos: (i) reconhecimento explícito da dupla posição
enunciativa; (ii) mecanismos de mitigação já adotados; (iii) protocolo
aprimorado para sessões futuras. Fundamentado em Lincoln & Guba (1985)
sobre confirmabilidade e Tracy (2020) sobre sinceridade metodológica.

## Sobre metodologia

### Por que as três tradições da análise de discurso são mantidas separadas?

Fundir Pêcheux, Fairclough e Foucault produz síntese falsa. Cada
tradição responde a uma pergunta epistemológica distinta:

- Pêcheux pergunta *de que posição ideológica se enuncia*;
- Fairclough pergunta *como o texto realiza relações de poder*;
- Foucault pergunta *que regime de verdade torna esses enunciados
  possíveis*.

Ver `docs/methodology.md` para discussão completa.

### Por que a skill não usa word cloud como leitura primária?

Word cloud é limitada como instrumento de leitura quantitativa porque:

- Não permite comparação precisa entre frequências (o cérebro humano
  tem dificuldade em comparar áreas de texto).
- Sofre viés de percepção por comprimento das palavras (palavras
  longas parecem mais frequentes).
- Não suporta ordenação clara.

A skill produz word cloud apenas como **ilustração** e usa **bar chart
horizontal** como leitura quantitativa primária, seguindo Cairo (2016).

### A CHD que a skill executa é a mesma do IRaMuTeQ?

Não. A CHD do IRaMuTeQ (implementando Reinert, 1990) é iterativa, por
qui-quadrado sobre matriz UCEs × formas lexicais. A skill faz uma
**reconstrução conceitual**: identifica classes lexicais teoricamente
fundamentadas e reporta a distribuição estimada.

Esse *caveat* está explícito no rodapé de todas as figuras de CHD
geradas pela skill via marcação obrigatória `[reprodução conceitual]`
(v2.0.0-metodologia, Passo 3).

### O α de Krippendorff é calculado?

Não. A skill opera com codificador único (o LLM interpretando o
material). Para replicabilidade no sentido de Krippendorff, é
necessário segundo codificador humano independente. O relatório
declara isso em "Limitações".

### Por que citar Halliday & Matthiessen (2014) na análise de transitividade?

Porque a distinção entre processos materiais, mentais, relacionais,
comportamentais, verbais e existenciais deriva da gramática
sistêmico-funcional de Halliday, e Fairclough (2003) explicitamente
mobiliza essa distinção em sua análise textual (dimensão texto do
modelo tridimensional). Citar apenas Fairclough sem Halliday oculta a
fundamentação linguística do modelo.

## Sobre técnica

### Preciso do relatório em PDF. Como faço?

O relatório é HTML autocontido. Duas opções:

1. Abrir o HTML no navegador e usar Ctrl+P → Salvar como PDF.
2. Usar ferramentas externas (pandoc, wkhtmltopdf) sobre o HTML.

### O HTML gerado é sempre autocontido?

Sim. Todas as bibliotecas vêm por CDN, todo o CSS está inline no
`<style>`, todo o JavaScript está inline no `<script>`. Você pode
abrir o HTML em qualquer computador com internet e ele funcionará. A
partir da v2.0.0-metodologia, as bibliotecas são carregadas sob
demanda (ECharts sempre; Cytoscape, D3, Plotly apenas quando
necessários), o que reduz o peso do HTML.

Sem internet, os charts falharão por não conseguirem baixar as libs.
Para uso offline, alternativa: incorporar as libs em base64 no HTML
(aumenta o arquivo mas remove dependência de rede).

### Como reporto um bug?

Abra uma issue em https://github.com/professordyx/qda-integrated-report/issues
usando o template `.github/ISSUE_TEMPLATE/bug_report.md`.

## Sobre licença e citação

### Posso usar a skill em consultoria comercial?

Sim, a CC BY 4.0 permite uso comercial. A obrigação é apenas de
atribuição: dar crédito ao autor, indicar mudanças feitas, e não
sugerir endosso.

### Como cito a skill em minha tese?

APA 7:

> Goulart, D. D. (2026). *QDA Integrated Report: skill de análise
> qualitativa integrada para relatórios HTML* (Version 2.0.0-metodologia)
> [Computer software]. https://github.com/professordyx/qda-integrated-report

BibTeX e CFF em `CITATION.cff`.

### Posso adaptar a skill e distribuir minha versão?

Sim, sob CC BY 4.0. Requisitos:

- Manter atribuição ao autor original.
- Indicar as mudanças feitas em relação ao original.
- Não sugerir endosso do autor original a sua versão adaptada.
- Manter a mesma licença (CC BY 4.0) ou compatível.

### Meu grupo de pesquisa quer contribuir. Como?

Leia `CONTRIBUTING.md`. As contribuições mais úteis são:

- Referências bibliográficas verificáveis para
  `references/apa7_master_references.md`.
- Suporte a novos idiomas.
- Testes com corpora de campos diversos (educação, saúde, política
  pública, administração pública) para amadurecer as heurísticas de
  codificação.
- Correções de bugs de renderização.
- Novos exemplos de aplicação (contribuições de terceiros com
  corpora anonimizados podem ser aceitas em um diretório
  `examples-community/`).

## Outras dúvidas?

- Abra uma issue com rótulo `question`.
- Ou envie e-mail: contato@dioceliogoulart.com.br
