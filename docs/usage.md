# Guia de uso

## 1. Acionamento

A skill é disparada quando o usuário sinaliza intenção de análise
qualitativa. Exemplos de prompts que acionam a skill:

- "Faça uma análise de conteúdo desta transcrição."
- "Simule uma CHD Reinert sobre esta entrevista."
- "Gere um relatório qualitativo em HTML."
- "Codificação axial deste grupo focal, por favor."
- "Análise crítica do discurso deste texto: quero as três tradições
  separadas."
- "Aplique o método IRaMuTeQ conceitualmente sobre este corpus."

Após o acionamento, a skill entra no **Passo 1 — Etapa interativa de
finalidade**, perguntando quatro parâmetros essenciais.

## 2. Etapa interativa

A skill sempre pergunta antes de proceder:

1. **Finalidade** (obrigatória):
   - **(A)** Apêndice metodológico de tese ou artigo acadêmico:
     máximo rigor, glossário técnico, autoavaliação metodológica
     visível.
   - **(B)** Entrega consultiva corporativa: linguagem executiva,
     insights acionáveis, sumário executivo proeminente, cartões
     de recomendação por entidade com horizontes 90 dias / 12 meses
     / 36 meses.
   - **(C)** Material didático para ensino de métodos qualitativos:
     tom pedagógico, exemplos comentados passo a passo.

2. **Idioma do entregável** (PT / ES / EN).

3. **Tipo de transcrição** (entrevista individual, grupo focal,
   múltiplas entrevistas).

4. **Requisitos adicionais** (paleta customizada, restrições de
   páginas, público multilíngue com necessidade de blocos paralelos).

Sem essa definição, a skill não prossegue. Isso preserva a coerência
epistemológica entre finalidade e formato.

## 3. Corpus de entrada

Formatos aceitos:

- `.txt` (UTF-8, plain text): recomendado.
- `.docx` (Microsoft Word).
- `.pdf` (com texto extraível; PDFs escaneados exigem OCR prévio).
- `.md` (Markdown).

Marcações reconhecidas para turnos de fala:

```
E: Fala do entrevistador.
P: Fala do participante.
```

```
Entrevistador: Fala do entrevistador.
Entrevistado: Fala do entrevistado.
```

```
[00:03:15] P1: Fala do participante 1 num grupo focal.
[00:03:42] P2: Fala do participante 2.
```

Se o corpus não vier com marcação, a skill perguntará se deve
segmentar automaticamente ou se o usuário quer editar antes.

## 4. Pseudonimização padronizada (v2.0.0-metodologia)

A partir da v2.0.0-metodologia, a convenção padronizada substitui
rotulações opacas (P1, P2) por rotulações mais informativas:

- **Pessoas individuais** em entrevista ou grupo focal:
  `Moderador` (ou `Entrevistador`) para quem conduz; `Participante-1
  … Participante-N` para os demais sujeitos.
- **Organizações ou instituições** em corpus corporativo,
  comunitário, escolar ou governamental: `Org-A … Org-N` em ordem
  alfabética por ordem de aparição no corpus.
- **Locais, produtos ou nomes próprios sensíveis**: substituir por
  indicador funcional (`cidade-sede`, `produto-âncora`, `capital-de-referência`).

A convenção segue Tracy (2020). A tabela de mapeamento é documentada
no início do relatório para rastreabilidade. Empresas globais
públicas (Canon, Meta, Amazon, Google) são preservadas quando
funcionam como referências didáticas externas ao corpus.

### 4.1 Glossário de variantes lexicais (multilíngue automatizado)

Se a transcrição vem de ferramenta *speech-to-text* aplicada a fala
plurilíngue (contextos latino-americanos PT-ES, europeus PT-ES-EN),
a skill cataloga substituições sistemáticas antes da Camada 1. Cada
entrada do glossário registra:

- Forma observada no corpus.
- Origem provável (*STT mishearing*, empréstimo lexical, *code-switching*).
- Forma normalizada na língua-alvo do relatório.
- Equivalente na segunda língua.
- Tipo (termo conceitual, técnico, marcador modal, nome próprio).

Exemplos:

- "instrução criativa" ← "destrucción creativa" (*mishearing*)
- "inversão" ← "inversión" (empréstimo, = investimento)
- "cremos que" ← "creemos que" (*code-switching*, = acreditamos que)

O glossário é publicado como seção 9 do relatório e permite auditoria
reversa da normalização aplicada.

## 5. Corpus muito grande (>100 mil tokens)

Se o corpus exceder cerca de 100 mil tokens, a skill:

- Alerta o usuário sobre o custo computacional e o risco de perda
  de granularidade.
- Sugere recortes por seção temática ou por entrevista mais
  relevante.
- Oferece análise sequencial por lote com síntese final.

## 6. Exemplo de uso por finalidade

### 6.1 Finalidade A — Apêndice acadêmico

```
Usuário: Anexei transcrição de 8 entrevistas semiestruturadas com
gerentes de PMEs sobre adoção de IA. Aplique a skill em modo A,
em português.

Skill: [Passo 1] Confirmado. Finalidade A, PT, múltiplas entrevistas.
      [Passo 2] Corpus: 42.318 palavras, 8 entrevistas, TTR 0,187.
                Vou aplicar a convenção padronizada de pseudonimização:
                Moderador para o entrevistador, Participante-1 a
                Participante-8 para os gerentes, Org-A a Org-C para
                as três empresas identificadas. Confirma?
Usuário: Sim.
Skill: [Passo 3] Camada 1 — frequências: adoção (78), integração (54),
                risco (42)... CHD identificou 5 classes... [Todas as
                figuras com marcação [reprodução conceitual]]
      [Passo 4] Camada 2 — 32 códigos abertos, 6 categorias axiais...
      [Passo 5] Camada 3 — 3 FDs identificadas...
      [Passo 6] Síntese...
      [Passo 7] Limitações... [Bloco reflexivo se aplicável]
      [Passo 8] HTML gerado em /mnt/user-data/outputs/...
      [Passo 9] Autoavaliação: 42/44 critérios atendidos.
      [Passo 10] Entrega: [HTML]
```

### 6.2 Finalidade B — Entrega consultiva

O relatório fica com:

- Sumário executivo com 3 insights acionáveis no topo. Se o público
  é multilíngue, cada *bullet* pode aparecer em bloco paralelo com
  segunda língua.
- Visualizações mais chamativas.
- Referências APA reduzidas (só as centrais).
- Sem seção de autoavaliação metodológica visível ao cliente.
- **Nova seção 7: Recomendações consultivas por entidade** com
  cartões estruturados. Cada cartão tem diagnóstico discursivo e
  três sub-blocos de ação (90 dias / 12 meses / 36 meses). Em
  corpus com pesquisador-participante, cartão adicional de
  recomendação metodológica reflexiva ao próprio pesquisador.

### 6.3 Finalidade C — Material didático

O relatório fica com:

- Glossário técnico expandido, com exemplos.
- Anotações passo a passo sobre decisões de codificação.
- Comentários pedagógicos ao lado de cada figura.
- Exercícios sugeridos ao final.

## 7. Troubleshooting

### 7.1 "Uma figura não apareceu no HTML"

- Verifique se o HTML abre corretamente no navegador (F12 → console).
- Se houver erro no console, reporte via
  `.github/ISSUE_TEMPLATE/bug_report.md`.
- Verifique se a biblioteca correspondente está sendo carregada
  (Cytoscape para grafos com clusters, D3 para dendrograma). A partir
  da v2.0.0-metodologia, o carregamento é sob demanda.

### 7.2 "A skill não fez a pseudonimização que eu queria"

- Você pode fornecer uma tabela de mapeamento manual em qualquer
  ponto: *"Substitua João → Participante-3 em todos os turnos."*
- Ou peça: *"Reverta a pseudonimização e refaça com estes mapeamentos: ..."*
- **Restrição absoluta**: a skill não altera a convenção padronizada
  sem confirmação explícita sua.

### 7.3 "O contraste está muito forte ou muito fraco"

- A paleta é WCAG 2.1 AA (mínimo 4,5:1). Se quiser AAA (7:1), peça:
  *"Reforce contrastes para WCAG AAA."*

### 7.4 "O corpus é em espanhol ou inglês mas a análise saiu em português"

- Sempre indique o idioma explicitamente no Passo 1.
- Se o corpus é bilíngue, indique qual idioma predomina e como
  tratar segmentos no outro idioma. O glossário de variantes lexicais
  (Passo 2, item 5) documenta as substituições aplicadas.

### 7.5 "Preciso do relatório em outro formato além de HTML"

- O relatório é HTML autocontido. Para PDF, use a função de impressão
  do navegador (Ctrl+P → Salvar como PDF).
- Para converter para Word, cole no Word ou use ferramentas externas
  (pandoc, por exemplo).

## 8. Boas práticas

- **Sempre pergunte-se: a finalidade escolhida é a correta?** Um
  apêndice acadêmico (A) tem convenções distintas de uma entrega
  consultiva (B).
- **Nunca use word cloud como leitura inferencial primária**: a
  skill produz word cloud apenas como ilustração; a leitura
  quantitativa está no bar chart.
- **Ao usar em pesquisa publicada, cite a skill formalmente** (ver
  `CITATION.cff` ou seção "Citação" do `README.md`).
- **Reconheça as limitações declaradas no Passo 7**: a análise é
  uma reconstrução conceitual, não uma execução do IRaMuTeQ real.
  A marcação `[reprodução conceitual]` nas figuras da Camada 1
  torna essa distinção transparente ao leitor. Para publicação em
  periódico A1, execute em software dedicado e confronte com o
  output da skill.
- **Em pesquisa-ação e consultoria**, ative o bloco reflexivo do
  Passo 7. Ele documenta a dupla posição enunciativa e propõe
  protocolo aprimorado para sessões futuras, seguindo Lincoln &
  Guba (1985) sobre confirmabilidade e Tracy (2020) sobre sinceridade
  metodológica.
