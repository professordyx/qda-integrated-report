# Changelog

Todas as mudanças notáveis nesta skill são documentadas neste arquivo.

O formato segue [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/)
e a numeração das versões adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/),
com o sufixo `-metodologia` indicando que a revisão é predominantemente
metodológica, agnóstica ao tema empírico de aplicação.

---

## [2.1.0-metodologia] — 2026-07-01

Publicação inicial pública no GitHub como repositório próprio
(`professordyx/qda-integrated-report`), com documentação alinhada ao padrão
adotado nos demais repositórios do autor.

### Adicionado
- `README.en.md` e `README.es.md` — versões em inglês e espanhol do README,
  com seletor de idioma, badges e identidade visual (tabelas, emojis de
  seção, blocos `<details>`).
- Seção **"Instalar a skill"** nos três READMEs, com instruções detalhadas e
  específicas para **Claude** (Claude.ai, Claude Code, Cowork), **Codex** e
  **Manus**.
- `docs/installation.md`: cenários de instalação para Codex e Manus.
- `qda-integrated-report.skill` — pacote `.zip` pronto para upload direto em
  claude.ai, incluído na raiz do repositório.
- ORCID (`0000-0001-5423-3596`) adicionado ao autor em `CITATION.cff`.

## [2.0.0-metodologia] — 2026-07-01

Revisão autoral do SKILL.md derivada da sessão de aplicação em grupo focal
executivo (maio/2026), com adições agnósticas quanto ao tema empírico da
pesquisa, para preservar a generalidade da skill em qualquer campo (saúde,
educação, política pública, gestão, sociologia, comunicação).

### Adicionado

- **Passo 2 — nomenclatura padronizada de pseudonimização.** Convenção
  substitui rotulações opacas (P1, P2) por rotulações mais informativas:
  `Moderador` (ou `Entrevistador`) para quem conduz, `Participante-1 …
  Participante-N` para os demais sujeitos, `Org-A … Org-N` para
  organizações ou instituições em ordem alfabética de aparição no corpus,
  e indicadores funcionais para locais, produtos ou nomes próprios
  sensíveis (por exemplo, `cidade-sede`, `produto-âncora`). A convenção
  segue Tracy (2020) sobre ética em pesquisa qualitativa.
- **Passo 2, item 5 (novo) — glossário de variantes lexicais em corpus
  multilíngue automatizado.** Procedimento sistemático de catalogação de
  substituições sistemáticas em transcrições *speech-to-text* aplicadas
  a fala plurilíngue (contextos latino-americanos PT-ES, europeus
  PT-ES-EN). Cada entrada do glossário registra: forma observada no
  corpus → origem provável (STT *mishearing*, empréstimo lexical,
  *code-switching*) → forma normalizada na língua-alvo do relatório →
  equivalente na segunda língua → tipo. Exemplos observados:
  "instrução criativa" ← "destrucción creativa"; "inversão" ←
  "inversión" (= investimento); "cremos que" ← "creemos que" (=
  acreditamos que).
- **Passo 3 — marcação obrigatória `[reprodução conceitual]`** nas
  figuras da Camada 1 quando IRaMuTeQ ou equivalente não foi executado
  no corpus. Torna transparente ao leitor que os coeficientes reportados
  (percentual de UCEs classificadas, variância acumulada, limiar de
  coocorrência) foram estimados por procedimento reprodutível mas não
  formal.
- **Passo 7 — nota reflexiva ao pesquisador-participante** para
  situações de pesquisa-ação, pesquisa docente e consultoria acadêmica
  em que o moderador coincide com o autor do relatório. Três elementos
  obrigatórios: (i) reconhecimento explícito da dupla posição
  enunciativa (educador-pesquisador, consultor-pesquisador,
  prático-pesquisador); (ii) descrição de mecanismos de mitigação já
  adotados no desenho da sessão; (iii) proposta de protocolo aprimorado
  para sessões futuras. Referências: Lincoln & Guba (1985) sobre
  confirmabilidade; Tracy (2020) sobre sinceridade metodológica.
- **Passo 8 — carregamento sob demanda de bibliotecas de visualização.**
  Política diferenciada: ECharts 5 sempre; echarts-wordcloud 2 quando
  Camada 1 for produzida; Cytoscape.js 3 como primeira escolha para
  grafos com clusters visuais nomeados; D3 v7 apenas para dendrograma
  da CHD ou visualizações não cobertas por ECharts; Plotly.js apenas
  se a interatividade científica de scatter/AFC for requisito.
- **Passo 8 — tipografia.** Sugestão de **Fraunces** (fonte variável
  com eixos `opsz` e `SOFT`) como fonte de *display* para entregas
  consultivas com identidade editorial mais expressiva, mantendo IBM
  Plex Sans/Serif/Mono nas demais funções.
- **Passo 8 — bloco bilíngue paralelo.** Componente reutilizável em
  finalidade B com público multilíngue: `display: grid;
  grid-template-columns: 1fr 1fr;`, com tag de língua no topo de cada
  coluna, aplicado a proposição central da síntese integradora,
  *bullets* do sumário executivo, síntese ao final de cada cartão de
  recomendação. Colapsa para uma coluna em viewport inferior a 768 px.
- **Passo 8 — cartão de recomendação por entidade.** Componente
  reutilizável em finalidade B: `grid-template-columns: 110px 1fr` no
  *desktop*, colapsando para coluna única no *mobile*. Cabeçalho
  esquerdo com tag (`Org-A`, `Comunidade 1`), nome pseudonimizado e
  setor. Corpo direito com diagnóstico e três sub-blocos de ação com
  horizontes temporais 90 dias / 12 meses / 36 meses. Borda esquerda
  em cor distinta por entidade (variáveis CSS `--c-org-A ... --c-org-N`).
- **Nova seção 7 no HTML: Recomendações consultivas** por entidade
  analisada (organização, comunidade, escola, unidade de saúde, ator
  político), com cartão adicional de recomendação metodológica
  reflexiva ao próprio pesquisador quando aplicável.
- **Nova seção 9 no HTML: Glossário de variantes lexicais** (apenas
  se aplicado no Passo 2, item 5).
- **Duas restrições absolutas adicionais**:
  - Nunca omitir a marcação `[reprodução conceitual]` nas figuras da
    Camada 1 quando o *software* dedicado não foi executado.
  - Nunca alterar a convenção de pseudonimização sem confirmação
    explícita do usuário.
- **`references/apa7_master_references.md`** — nova seção *Confiabilidade,
  Trustworthiness e Ética em Pesquisa Qualitativa* com Lincoln & Guba
  (1985) e Tracy (2020), verificadas em fontes independentes (SAGE,
  Wiley, UNT Libraries, VitalSource, scirp.org, Amazon), com anotação
  do uso específico na skill (Passos 2 e 7).
- **Metadados de frontmatter**: campos `version:`, `author:`,
  `author_url:` e restauração de `license: CC BY 4.0` (que estava
  como *Proprietary* na versão v1.0.0).

### Removido

Elementos que constavam em versão intermediária de trabalho (nunca
publicada) e que foram descartados para preservar a generalidade
agnóstica ao tema empírico:

- Identidade visual do autor (paleta teal-petrol/âmbar/menta com Georgia
  e Calibri). Retornou a paleta neutra WCAG AA (`assets/color_palette.css`).
- Menções a geração de PDF via Chromium headless (Playwright). O escopo
  passa a ser HTML único autocontido.
- Arquivo `scripts/generate_pdf.py` (removido do repositório).
- Arquivo `references/rendering_pitfalls.md` (removido do repositório).
- Arquivos `assets/branding/BRAND_GUIDE.md` e `assets/branding/brand_theme.css`
  (removidos do repositório).
- Diretório `examples/paex-fdc-2026/` (170 KB de exemplo específico
  removido; a skill volta a ser distribuída sem exemplos anexos, para
  permitir uso genérico em qualquer campo).
- Arquivos de documentação técnica correspondentes em `docs/`:
  `pdf_generation.md`, `rendering.md`, `branding.md`.

### Modificado

- Versão: `1.0.0` → `2.0.0-metodologia`. O sufixo indica que a revisão é
  predominantemente metodológica, sem incremento na dimensão de suporte
  técnico (PDF, identidade visual) que estivera em prototipagem interna.
- `README.md` reescrito para refletir o escopo agnóstico ao tema
  empírico e a nova política de carregamento de bibliotecas sob demanda.
- `CITATION.cff` atualizado com versão `2.0.0-metodologia` e resumo
  revisado.

---

## [1.0.0] — 2026-05-08

### Adicionado

- Versão inicial da skill.
- Geração de relatório HTML único, autocontido, responsivo, com três
  camadas analíticas: estatística textual lexicográfica (à la
  IRaMuTeQ), codificação axial e seletiva (à la ATLAS.ti, MAXQDA,
  NVivo), análise crítica do discurso diferenciada em três tradições
  (Pêcheux/Orlandi, Fairclough/Wodak, Foucault).
- Etapa interativa inicial de escolha da finalidade (A — acadêmica,
  B — consultiva, C — didática).
- Conformidade WCAG 2.1 AA.
- Referências APA 7 verificáveis com DOI/ISBN.
- Sete arquivos de referência (`references/`) cobrindo tradições
  teóricas, softwares, princípios de design e critérios de qualidade.
- Utilitário `scripts/wcag_contrast_check.py`.

---

[2.0.0-metodologia]: https://github.com/professordyx/qda-integrated-report/compare/v1.0.0...v2.0.0-metodologia
[1.0.0]: https://github.com/professordyx/qda-integrated-report/releases/tag/v1.0.0
