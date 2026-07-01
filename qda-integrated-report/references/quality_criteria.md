# Critérios de Qualidade — Autoavaliação Obrigatória

Antes de entregar o HTML, executar autoavaliação contra TODOS os critérios abaixo. Sinalizar no relatório (em seção dedicada `<self_review>` se a finalidade for A — apêndice acadêmico) quaisquer pontos não plenamente atendidos.

---

## 1. Diferenciação epistemológica

- [ ] Toda inferência da Camada 2 declara a tradição de análise de conteúdo mobilizada (Bardin, Krippendorff ou Mayring).
- [ ] Toda inferência da Camada 3 declara a tradição de análise de discurso mobilizada (Pêcheux/Orlandi, Fairclough/Wodak ou Foucault).
- [ ] As três tradições da Camada 3 aparecem em subseções separadas, não fundidas.
- [ ] A síntese integradora (Passo 6 do workflow) explicita a coexistência das tradições, não a sua fusão.

## 2. Citações e referências

- [ ] Toda referência citada existe e é verificável em fonte oficial (editora, DOI, ISBN).
- [ ] Toda citação inclui DOI ou ISBN quando disponível.
- [ ] Citações marcadas com `[verificação pendente]` quando não foi possível confirmar.
- [ ] Lista de referências segue rigorosamente APA 7ª edição.
- [ ] Não há referências fabricadas (verificação dupla — confronto com `apa7_master_references.md`).

## 3. Rastreabilidade

- [ ] Cada código aponta para linhas/turnos específicos da transcrição (e.g., "Cód. 12 — Inovação aberta — turnos 23, 47, 89").
- [ ] Cada FD ou enunciado discursivo aponta para o trecho específico.
- [ ] Cada classe da CHD reporta o percentual de UCEs classificadas.
- [ ] Visualizações trazem fonte ("Dados: corpus de N entrevistas, M turnos").

## 4. Visualizações

- [ ] Toda visualização tem título descritivo.
- [ ] Toda visualização tem `aria-label` ou `role="img"` no container.
- [ ] Toda visualização tem parágrafo descritivo alternativo (`<p class="alt-text">`).
- [ ] Word clouds estão presentes apenas como ilustração; bar chart ou lollipop é a leitura primária para frequências.
- [ ] Sem chartjunk (sombras 3D, gradientes decorativos, bordas duplas).
- [ ] Sem donut, pie, radar, funnel.

## 5. Acessibilidade WCAG 2.1 AA

- [ ] Contraste de texto ≥ 4.5:1.
- [ ] Contraste de elementos gráficos e UI ≥ 3:1.
- [ ] Cor não é único veículo de informação.
- [ ] Layout funcional em viewport de 320px.
- [ ] Navegação por teclado funcional.
- [ ] Tamanho de toque ≥ 44 × 44 px (mobile).
- [ ] Print stylesheet presente.

## 6. Anti-patterns de escrita (userPreferences)

Revisão obrigatória antes da entrega:

- [ ] **Travessões/em-dashes** (—): no máximo 1 por parágrafo longo, e apenas quando vírgula, parênteses ou dois-pontos comprometeriam a clareza. Nunca como marcador genérico de ênfase.
- [ ] **Adjetivos de ênfase vazios** ("crucial", "fundamental", "essencial", "vital", "indispensável", "chave"): eliminados a menos que haja justificação empírica explícita no mesmo parágrafo. Preferir formulações descritivas ("requerido para X", "condição de Y").
- [ ] **"Não apenas... mas também..."** e variantes ("não só... mas também...", "não meramente... mas..."): proibidas. Reescrever em sentença direta.
- [ ] **Tríades retóricas previsíveis** (A, B e C, sempre na mesma ordem): variar número de itens, ordem e estrutura sintática.
- [ ] **Progressão simétrica artificial** (1 → 2 → 3 → conclusão): rejeitar linearidade falsa. Permitir assimetrias, contraevidências e retratações antes de fechar argumentos.
- [ ] **Gerúndios e particípios de fechamento** ("considerando...", "tendo em vista...", "destacando que...", "levando em conta...", "dado que..."): proibidos. Preferir verbos finitos e ações concretas.
- [ ] **Metáforas e imagens poéticas** em texto argumentativo: omitir, salvo se a metáfora carrega peso conceitual específico não substituível por termo técnico.
- [ ] **Antecipação de conclusões** em contextos pedagógicos ou analíticos: não entregar a resposta antes da apresentação das evidências. Formular perguntas, hipóteses e tensões antes de concluir.
- [ ] **Generalidades sem ancoragem**: toda afirmação substantiva acompanhada de exemplo concreto, dado, fonte verificável ou citação. Quando não há evidência, escrever literalmente: "Não é possível afirmar com os dados disponíveis."
- [ ] **Transições genéricas** ("portanto", "assim", "deste modo", "consequentemente"): apenas quando o nexo lógico é genuíno e demonstrável. Preferir conectores explícitos ("a evidência X implica Y porque...", "isso contradiz Z, uma vez que...").
- [ ] **Pronomes pessoais e marcadores autorais** ("eu", "nós", "em minha experiência", "em nosso estudo"): preservados em escrita autoral, reflexiva ou de relatório de pesquisa. Não despersonalizar artificialmente.
- [ ] **Revisão estritamente gramatical**: quando o pedido é só corrigir gramática, restringir-se a ortografia, pontuação, concordância, tempo verbal e sintaxe. Não reescrever, não reorganizar parágrafos, não substituir sinônimos.

## 7. Limitações e ceticismo epistemológico

- [ ] Seção dedicada lista pelo menos 5 limitações metodológicas concretas.
- [ ] Pelo menos 3 fontes de viés interpretativo identificadas.
- [ ] Recomendações de validação adicional (rodar IRaMuTeQ real, codificação por segundo pesquisador, member checking).
- [ ] Reconhecimento explícito de que a análise é uma simulação conceitual a partir do corpus, não substitui execução em software dedicado.

## 8. Adaptação à finalidade escolhida

### Se finalidade A (apêndice acadêmico)
- [ ] Profundidade epistemológica máxima.
- [ ] Glossário técnico ao final.
- [ ] Seção `<self_review>` explícita com autoavaliação contra cada critério deste documento.
- [ ] Referências APA 7 completas com DOI/ISBN.
- [ ] Possibilidade de impressão em PDF acadêmico via print stylesheet.

### Se finalidade B (entrega consultiva)
- [ ] Sumário executivo proeminente no topo (3 bullets de no máximo 2 linhas cada).
- [ ] Linguagem executiva (sem jargão acadêmico denso).
- [ ] Visualizações de impacto na primeira dobra.
- [ ] Recomendações práticas em seção dedicada.
- [ ] Referências reduzidas a um quadro lateral discreto.

### Se finalidade C (material didático)
- [ ] Exemplos comentados passo a passo em cada camada.
- [ ] Glossário expandido com definições e analogias.
- [ ] Tom pedagógico (sem ser condescendente).
- [ ] Anotações marginais sobre decisões metodológicas.
- [ ] Questões de reflexão ao final de cada camada.

---

## Procedimento de autoavaliação no momento da entrega

1. Antes de salvar o HTML, percorrer a checklist completa.
2. Para cada item não atendido: corrigir, ou registrar a justificativa.
3. Em finalidade A, incluir um `<details>` no HTML com a checklist completa marcada como atendida/não atendida e justificativas.
4. Em finalidades B e C, manter a checklist apenas como log interno.
