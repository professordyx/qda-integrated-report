# Contribuindo para o QDA Integrated Report

Obrigado pelo interesse em contribuir com esta skill. Este documento
consolida as expectativas metodológicas, técnicas e éticas para
contribuições. Ele existe para preservar o rigor científico da skill
ao mesmo tempo em que se abre a colaboração externa.

Autor original e mantenedor: **Prof. Dr. Diocélio Dornela Goulart**
(Fundação Dom Cabral / PUC Minas).

---

## 1. Tipos de contribuição bem-vindas

- **Relato de bug** — falha de renderização de HTML,
  chart não exibido, erro em JavaScript inline, contraste WCAG abaixo
  do mínimo, quebra em modo de impressão (Ctrl+P), etc.
- **Sugestão de referência adicional** — obras de análise de conteúdo,
  análise de discurso ou desenho de visualização que ampliem
  `references/apa7_master_references.md`. Cada sugestão deve trazer
  DOI ou ISBN verificável.
- **Correção de fatos** — erros em citações, DOIs errados, datas
  incorretas em referências existentes.
- **Novo idioma de saída** — expansão da skill para além de PT/ES/EN
  (com stopwords, lemas e stem, no mínimo).
- **Novo tipo de visualização** — figura adicional que traga leitura
  epistemologicamente diferenciada.
- **Melhoria da acessibilidade** — reforço da conformidade WCAG,
  correção de aria-labels ausentes, ajustes de contraste.
- **Extensão do exemplo** — outros corpora reais anonimizados,
  demonstrando aplicações em diferentes campos.

## 2. Tipos de contribuição que NÃO serão aceitas

- Fusão das três tradições da análise de discurso (Pêcheux, Fairclough
  e Foucault). A diferenciação epistemológica é constitutiva da
  skill; propostas de "unificação" serão recusadas.
- Word cloud como elemento inferencial primário (permitido apenas
  como ilustração).
- Referências sem DOI ou ISBN verificável.
- Adjetivos de ênfase vazios em qualquer documentação ("crucial",
  "fundamental", "essencial", "vital", "indispensável", "chave" sem
  justificação empírica no mesmo parágrafo).
- Construções "não apenas... mas também..." e suas variantes.
- Antecipação de conclusões antes da apresentação das evidências em
  contexto analítico ou pedagógico.
- Modificações que quebrem a paleta WCAG AA (contraste mínimo 4,5:1
  para texto).

Estes critérios estão detalhados em `qda-integrated-report/references/quality_criteria.md`.

## 3. Fluxo para contribuir

### 3.1 Antes de abrir issue ou PR

1. Verifique o `CHANGELOG.md` para conferir se a mudança já não está
   em andamento.
2. Pesquise em issues existentes (abertas e fechadas) por relato
   semelhante.
3. Leia `qda-integrated-report/SKILL.md` integralmente para
   compreender o workflow em 11 passos.

### 3.2 Relato de bug

Use o template em `.github/ISSUE_TEMPLATE/bug_report.md`. Inclua:

- Versão da skill (checar `SKILL.md` — campo `version`).
- Comportamento observado × comportamento esperado.
- Corpus de teste (mínimo suficiente para reproduzir).
- Console do navegador (F12 → Console) para bugs de renderização de HTML.
- Screenshots quando aplicável.

### 3.3 Sugestão de referência

Use o template em `.github/ISSUE_TEMPLATE/reference_suggestion.md`.
Inclua:

- Referência completa em formato APA 7.
- DOI ou ISBN verificável.
- Justificativa: qual seção da skill se beneficia da inclusão?
- Trecho relevante (com número de página) que sustenta a proposta
  de uso.

### 3.4 Pull request

- Trabalhe em um branch descritivo (`fix/chd-dendrogram-clipping`,
  `feat/spanish-stopwords`, `docs/apa7-additional-refs`).
- Faça commits pequenos com mensagens no imperativo em PT-BR
  ("Corrige clipping do dendrograma da CHD" e não "corrigido").
- Inclua ou atualize documentação em `docs/` sempre que alterar
  comportamento observável da skill.
- Se alterar o CSS ou os scripts, execute `scripts/wcag_contrast_check.py`
  e reporte os resultados no PR.
- Se alterar a estrutura do HTML gerado, teste com pelo menos um corpus
  de ≥3.000 palavras, abra o HTML no navegador e anexe capturas de tela
  das visualizações ao PR.

## 4. Estilo de escrita da documentação

A skill exige que sua documentação leia como texto autoral, não como
saída média de modelo de linguagem. Aplicam-se as **regras de estilo
autoral** do autor:

1. Travessão (em-dash): no máximo 1 por parágrafo longo, e apenas se
   vírgula, parênteses ou dois-pontos comprometerem a clareza.
2. Adjetivos de ênfase vazios eliminados sem justificação empírica.
3. Construção "não apenas... mas também..." e variantes proibidas.
4. Tríades retóricas (a, b, e c) evitadas como reflexo automático;
   variar quantidade, ordem e estrutura sintática.
5. Progressão simétrica artificial (1→2→3→conclusão) rejeitada; aceitar
   assimetrias, contraevidências, exceções e retratações.
6. Gerúndios e particípios de fechamento ("considerando…", "tendo em
   vista…", "destacando que…") proibidos.
7. Metáforas poéticas em texto argumentativo omitidas, salvo se
   carregarem peso conceitual insubstituível por termo técnico.
8. Antecipação de conclusões em contexto pedagógico ou analítico
   proibida.
9. Generalidades sempre ancoradas em exemplo, dado, fonte verificável
   ou citação; sem evidência: escrever literalmente "Não é possível
   afirmar com os dados disponíveis".
10. Transições genéricas ("portanto", "assim") só quando o vínculo
    lógico é genuíno e demonstrável.
11. Preservar pronomes de primeira pessoa em contexto autoral.
12. Em revisão gramatical estrita: restringir-se a ortografia,
    pontuação, concordância, tempo verbal e sintaxe.

## 5. Revisão e aceite

O mantenedor revisará cada PR contra:

- Os critérios de qualidade em `references/quality_criteria.md`.
- A conformidade com este `CONTRIBUTING.md`.
- A não regressão dos exemplos existentes.
- A preservação da diferenciação epistemológica das tradições.

O tempo médio de resposta a issues e PRs é de 5 a 15 dias úteis, a
depender da carga acadêmica do mantenedor.

## 6. Reconhecimento

Contribuidores serão reconhecidos em uma seção `## Contributors` do
`README.md`. Se você preferir permanecer anônimo, sinalize no PR.

## 7. Licença das contribuições

Ao contribuir, você concorda em licenciar sua contribuição sob a
mesma **CC BY 4.0** aplicada ao restante do repositório. Isso
permite reuso amplo com atribuição.

## 8. Código de conduta

Adotamos o [Contributor Covenant v2.1](https://www.contributor-covenant.org/pt-br/version/2/1/code_of_conduct/).
Ver `CODE_OF_CONDUCT.md` para o texto integral.

---

Se este documento não cobrir sua dúvida, abra uma issue com o rótulo
`question` ou escreva para: contato@dioceliogoulart.com.br.
