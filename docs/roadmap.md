# Roteiro de futuro

Este documento lista funcionalidades sob avaliação para versões
futuras. É indicativo, não compromissivo. Prioridades podem mudar
conforme demandas de pesquisa do autor e contribuições da
comunidade.

## Versão 2.1.0 — planejada

- **Suporte a alemão** (stopwords, lemmas, referências APA em
  alemão para Mayring e Wodak originais).
- **Suporte a francês** (essencial para autores como Pêcheux,
  Foucault e Reinert em edições originais).
- **Detecção automática de idioma** do corpus.
- **Expansão do glossário de variantes lexicais** para novos pares
  de línguas (PT-EN, ES-EN) além de PT-ES já contemplado.
- **Modo `finalidade D`** — parecer de pesquisador para artigo em
  peer review, com foco em avaliação metodológica de trabalho de
  terceiros.

## Versão 2.2.0 — em avaliação

- **Integração opcional com IRaMuTeQ real** via chamada de linha
  de comando: quando o software está instalado localmente, a
  skill pode executá-lo e trazer os outputs reais para o
  relatório, substituindo a reconstrução conceitual da CHD.
- **Exportação para RIS/BibTeX** das referências APA 7
  utilizadas em cada relatório.
- **Modo comparativo**: análise de dois corpora paralelos com
  visualizações de contraste.
- **Integração com Zotero** para importação direta de referências
  do usuário.

## Versão 3.0.0 — visão de longo prazo

- **Segundo codificador simulado**: rodar codificação em duas
  passadas com diretrizes ligeiramente distintas e calcular
  α de Krippendorff aproximado sobre as duas passadas. Utilidade:
  sinalizar quais códigos são estáveis e quais são ambíguos.
- **Análise longitudinal**: séries temporais de entrevistas ao
  longo de meses, com detecção de mudança discursiva.
- **Suporte a corpus multimodal**: incluir análise de imagens
  (frames de vídeo) e áudio (prosódia) além de texto.
- **API REST**: expor o gerador de relatório HTML como serviço web
  para integração com outras ferramentas.

## Ideias sob avaliação

Registradas aqui para não perder, sem compromisso de implementação:

- Testes de qualidade automatizados (pytest sobre parsing e
  autoavaliação; testes de contraste WCAG via `wcag_contrast_check.py`).
- Suporte a temas customizados via variáveis CSS.
- Modo "somente análise" (sem geração de HTML, apenas retorno
  textual estruturado em JSON) para integração com pipelines.
- Modo "peer review" — a skill produz relatório com anotações de
  autoavaliação embutidas para revisão por segundo pesquisador.

## Como propor uma nova feature

Abra uma issue com o template
`.github/ISSUE_TEMPLATE/feature_request.md`. Justifique com:

1. Problema metodológico ou técnico motivador.
2. Solução proposta em termos concretos.
3. Compatibilidade com a diferenciação epistemológica obrigatória.
4. Rascunho de implementação (se possível).

## Compromissos que serão mantidos

Independente da direção do desenvolvimento futuro, os seguintes
compromissos são estruturais:

- **Diferenciação epistemológica das três tradições da análise de
  discurso**: nunca serão fundidas.
- **Diferenciação epistemológica entre Bardin, Krippendorff e
  Mayring**: nunca serão apagadas.
- **Conformidade WCAG 2.1 AA**: não será relaxada.
- **Verificabilidade das referências**: nenhuma referência sem
  DOI/ISBN entrará na lista mestra.
- **Licença aberta CC BY 4.0**: não será relicenciada para modelo
  mais restritivo.
- **Autoria e atribuição**: qualquer distribuição derivada deve
  manter atribuição ao autor original.
