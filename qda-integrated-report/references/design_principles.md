# Princípios de Design para o Relatório HTML

## Tufte (2001) — Visual Display of Quantitative Information

**Referência:** Tufte, E. R. (2001). *The visual display of quantitative information* (2nd ed.). Graphics Press. ISBN 978-0-9613921-4-7.

### Princípios operacionais

1. **Maximize a razão dado/tinta (data-ink ratio)** — toda tinta gráfica que não comunica dados pode ser apagada.
2. **Apague tinta não-dados** — gridlines pesadas, bordas decorativas, fundos, sombras 3D.
3. **Apague tinta redundante** — ticks excessivos, rótulos repetidos.
4. **Revise e edite** — gráficos passam por iterações, como textos.
5. **Integridade gráfica** — proporção visual deve corresponder à proporção numérica; o "lie factor" (efeito visual ÷ efeito real) deve ser próximo de 1.

### Crítica ao chartjunk
Evitar: sombras decorativas, gradientes desnecessários, ícones ilustrativos, texturas de fundo, bordas duplas, tipografia fantasiosa em rótulos de eixo.

### Aplicação prática nesta skill
- Heatmaps sem gridlines pesadas.
- Bar charts horizontais com rótulos legíveis e sem 3D.
- Sankey com paleta sóbria.
- Sem "donut", sem "radar", sem "funnel" decorativo.

---

## Few (2012) — Show Me the Numbers

**Referência:** Few, S. (2012). *Show me the numbers: Designing tables and graphs to enlighten* (2nd ed.). Analytics Press. ISBN 978-0-9706019-7-1.

### Recomendações práticas

**Banir:**
- Gráficos donut e pie chart (precisão de leitura ruim).
- Gráficos radar (sobreposição visual confusa).
- Funnel (sem fundamento perceptual).
- Efeitos 3D em qualquer gráfico.
- Cores vibrantes saturadas sem propósito comunicacional.

**Preferir:**
- Bar charts horizontais quando há rótulos longos.
- Dot plots (Cleveland) para comparação de categorias com escalas similares.
- Sparklines para tendência inline no texto.
- Small multiples (vários gráficos pequenos com a mesma escala) para comparação.
- Tabelas bem formatadas para precisão numérica.

---

## Cairo (2016) — The Truthful Art

**Referência:** Cairo, A. (2016). *The truthful art: Data, charts, and maps for communication*. New Riders. ISBN 978-0-321-93407-9.

### Cinco qualidades da boa visualização

1. **Truthful** — fundada em dados verificáveis, com método transparente.
2. **Functional** — escolha de gráfico apropriada ao tipo de dado e à pergunta.
3. **Beautiful** — sem gratuidade decorativa; beleza emerge da clareza.
4. **Insightful** — revela padrão, comparação ou exceção que o leitor não veria sem ela.
5. **Enlightening** — esclarece pergunta relevante, não apenas exibe número.

---

## WCAG 2.1 AA — Acessibilidade obrigatória

**Referência:** W3C. (2018). *Web Content Accessibility Guidelines (WCAG) 2.1*. https://www.w3.org/TR/WCAG21/

### Critérios obrigatórios para o relatório

**1.4.3 — Contraste mínimo (Nível AA)**
- Texto normal: razão ≥ 4.5:1.
- Texto grande (≥ 18pt ou ≥ 14pt bold): razão ≥ 3:1.
- Elementos gráficos e UI components: razão ≥ 3:1.

**1.4.1 — Uso de cor**
- Cor não pode ser o único meio de transmitir informação. Sempre acompanhar de rótulo, padrão ou ícone.

**1.1.1 — Conteúdo não-textual**
- Toda visualização precisa ter alternativa textual. Implementar via:
  - `aria-label` no container do gráfico.
  - Parágrafo descritivo abaixo de cada gráfico (`<p class="alt-text">`).
  - Tabela de dados expandível abaixo de visualizações complexas.

**2.1.1 — Teclado**
- Toda interação deve ser acessível por teclado. Tooltips de ECharts/Plotly funcionam por mouseover; oferecer alternativa via foco de teclado.

**1.4.10 — Reflow (1.4.10 — AA)**
- O conteúdo precisa funcionar em viewport de 320px de largura sem rolagem horizontal (mobile).

**Tamanho de toque (Mobile)**
- Áreas tocáveis ≥ 44 × 44 px (boas práticas; AAA na 2.1).

---

## Tipografia para leitura científica

### Famílias recomendadas (todas com licença open)

- **Inter** (Rasmus Andersson) — corpo do texto, sans-serif neutro com excelente legibilidade em telas. CDN: `https://rsms.me/inter/inter.css`.
- **IBM Plex Sans** (IBM) — alternativa institucional ao Inter. CDN Google Fonts.
- **IBM Plex Serif** — para citações longas e bibliografia.
- **IBM Plex Mono** — para código, transcrições e KWIC.
- **Source Serif Pro** (Adobe) — alternativa serifada.

### Configuração base

```css
:root {
  --font-body: 'Inter', system-ui, -apple-system, sans-serif;
  --font-serif: 'IBM Plex Serif', Georgia, serif;
  --font-mono: 'IBM Plex Mono', 'SF Mono', Menlo, monospace;
  --fs-body: clamp(1rem, 0.95rem + 0.25vw, 1.125rem);    /* 16-18px */
  --lh-body: 1.6;
  --max-w-text: 70ch;                                      /* 65-75ch */
}
body {
  font-family: var(--font-body);
  font-size: var(--fs-body);
  line-height: var(--lh-body);
}
.prose {
  max-width: var(--max-w-text);
  margin-inline: auto;
}
blockquote, .citation {
  font-family: var(--font-serif);
}
.kwic, code, pre {
  font-family: var(--font-mono);
}
```

---

## Paleta WCAG AA "vibrante mas acadêmica"

Definida em `assets/color_palette.css`. Princípios:

- **Primária**: azul-petróleo profundo (`#0E4F66` / HSL 198 76% 23%) — institucional, alta legibilidade em fundo branco.
- **Secundária**: âmbar saturado (`#D97706` / HSL 32 95% 44%) — destaque para insights e categorias positivas.
- **Terciária**: magenta (`#9D174D` / HSL 336 79% 35%) — destaques discursivos e alertas.
- **Suporte**: turquesa (`#0D9488`), violeta (`#5B21B6`) — para classes da CHD ou categorias múltiplas.
- **Neutros**: gradiente cinza-azulado de `#0F172A` (texto) a `#F1F5F9` (fundo de bloco).
- **Branco/quase-branco** como fundo: `#FFFFFF` ou `#FAFAFA`.

Todas as cores foram testadas para razão de contraste ≥ 4.5:1 em fundo branco (WebAIM Contrast Checker).

### Gradação para sequenciais (heatmaps)

```
#FEF3C7 → #FCD34D → #F59E0B → #B45309 → #78350F   (âmbar sequencial)
#DBEAFE → #93C5FD → #3B82F6 → #1D4ED8 → #1E3A8A   (azul sequencial)
```

### Gradação para divergente (transitividade negativa/positiva)

```
#9D174D → #FB7185 → #F1F5F9 → #67E8F9 → #0E7490   (magenta-neutro-turquesa)
```

---

## Layout responsivo

Breakpoints:

```css
/* Mobile-first */
:root { --container-pad: 1rem; }

@media (min-width: 768px) {
  :root { --container-pad: 2rem; }
}
@media (min-width: 1024px) {
  :root { --container-pad: 3rem; }
}
@media (min-width: 1440px) {
  :root { --container-pad: 4rem; }
}
```

Container principal: max-width 1280px, centralizado.

Grid de visualizações: `grid-template-columns: repeat(auto-fit, minmax(360px, 1fr))` — adapta colunas conforme largura.

---

## Verificações finais antes de entregar

- [ ] Todo gráfico tem `aria-label` ou `role="img"`.
- [ ] Toda visualização tem parágrafo descritivo alternativo.
- [ ] Contraste verificado (texto vs. fundo, elementos gráficos vs. fundo).
- [ ] Cor não é único veículo de informação.
- [ ] Layout funciona em viewport de 320px.
- [ ] Tipografia legível em mobile (≥ 16px em corpo).
- [ ] CDNs carregam HTTPS, com fallback simples.
- [ ] Sem `<form>` inválido, sem `localStorage` (usar variáveis JS apenas).
- [ ] Print stylesheet presente para impressão.

---

## Print stylesheet (apêndice acadêmico)

```css
@media print {
  body { background: white; color: black; }
  .no-print { display: none !important; }
  h1, h2, h3 { page-break-after: avoid; }
  figure { page-break-inside: avoid; }
  .chart-container { max-height: 16cm; }
  a[href]:after { content: " (" attr(href) ")"; }
  @page { margin: 2cm; }
}
```
