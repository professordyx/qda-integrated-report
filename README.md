<div align="center">

# 🧠 QDA Integrated Report
### Skill de análise qualitativa integrada para relatórios HTML

[![Licença](https://img.shields.io/badge/licen%C3%A7a-CC%20BY%204.0-blue?style=flat-square)](LICENSE)
[![Versão](https://img.shields.io/badge/vers%C3%A3o-2.0.0--metodologia-6f42c1?style=flat-square)](CHANGELOG.md)
[![Formato](https://img.shields.io/badge/formato-Claude%20Skill-8A2BE2?style=flat-square)](https://docs.claude.com/en/docs/skills)
[![WCAG](https://img.shields.io/badge/acessibilidade-WCAG%202.1%20AA-2ea44f?style=flat-square)](qda-integrated-report/scripts/wcag_contrast_check.py)
[![Autor](https://img.shields.io/badge/autor-Dr.%20Dioc%C3%A9lio%20Dornela%20Goulart-informational?style=flat-square)](https://orcid.org/0000-0001-5423-3596)
[![ORCID](https://img.shields.io/badge/ORCID-0000--0001--5423--3596-a6ce39?style=flat-square&logo=orcid&logoColor=white)](https://orcid.org/0000-0001-5423-3596)

🇧🇷 **Português** &nbsp;·&nbsp; [🇪🇸 Español](README.es.md) &nbsp;·&nbsp; [🇬🇧 English](README.en.md)

</div>

---

**QDA Integrated Report** é uma *skill* para o Claude (Anthropic) que produz um
**relatório HTML único, autocontido e responsivo de análise qualitativa** a partir de
transcrições de entrevistas individuais, grupos focais ou sessões de discussão —
aplicável a qualquer campo empírico (saúde, educação, política pública, gestão,
sociologia, comunicação).

> 🎓 Autoria: **Prof. Dr. Diocélio Dornela Goulart** — Doutor em Administração (PUC
> Minas, tese defendida em agosto de 2025) · Fundação Dom Cabral (FDC). Distribuída
> sob **CC BY 4.0**.

---

## 🧬 O que a skill faz

Executa três camadas analíticas integradas sobre uma transcrição, cada uma declarando
explicitamente a tradição epistemológica mobilizada:

| Camada | Inspiração | Saídas visuais |
|---|---|---|
| 1️⃣ **Estatística textual lexicográfica** | IRaMuTeQ (método Reinert, 1990) | Nuvem ilustrativa, bar chart de especificidades, grafo de similitude, dendrograma da CHD, scatter da AFC |
| 2️⃣ **Codificação axial e seletiva** | ATLAS.ti, MAXQDA, NVivo — via Bardin (2016), Krippendorff (2018), Mayring (2014) | Códigos abertos, mapa conceitual, heatmap código × documento, Sankey de co-ocorrências |
| 3️⃣ **Análise crítica do discurso** | Pêcheux/Orlandi, Fairclough/Wodak/van Dijk, Foucault (diferenciados) | Rede de formações discursivas, matriz de transitividade e modalidade, regimes de verdade |

As três tradições de análise de discurso **não são fundidas** — a coexistência
epistemológica é explicitada em subseções separadas, nunca triangulada. O relatório
segue **WCAG 2.1 AA**, referências **APA 7** verificáveis com DOI/ISBN, e passa por um
checklist obrigatório de autoavaliação metodológica antes da entrega.

---

## ✨ Novidades da v2.0.0-metodologia

- **Pseudonimização padronizada** (Tracy, 2020) — `Moderador`, `Participante-1…N`,
  `Org-A…N`, indicadores funcionais (`cidade-sede`, `produto-âncora`).
- **Glossário de variantes lexicais** para corpus multilíngue automatizado (PT-ES-EN),
  cobrindo *STT mishearing*, empréstimo lexical e *code-switching*.
- **Marcação obrigatória `[reprodução conceitual]`** nas figuras da Camada 1 quando o
  software real (IRaMuTeQ etc.) não foi executado.
- **Nota reflexiva ao pesquisador-participante** para pesquisa-ação, pesquisa docente e
  consultoria acadêmica (Lincoln & Guba, 1985; Tracy, 2020).
- **Carregamento sob demanda** das bibliotecas de visualização (ECharts, wordcloud,
  Cytoscape.js, D3, Plotly).
- **Bloco bilíngue paralelo** e **cartão de recomendação por entidade** (90 dias / 12
  meses / 36 meses) para entregas consultivas.

Histórico completo em [`CHANGELOG.md`](CHANGELOG.md).

---

## 👤 Autoria e contato

| | |
|---|---|
| **Nome** | Prof. Dr. Diocélio Dornela Goulart |
| **E-mail** | diocelio.goulart@educ.fdc.org.br |
| **Instituição de vínculo** | Fundação Dom Cabral (FDC) — Professor Core Faculty Associate |
| **Titulação** | Doutor em Administração — PUC Minas (tese defendida em agosto de 2025) |
| **Pesquisa** | Pós-doutorado em modelos preditivos e IA — UNESP · Bolsista de Produtividade CNPq |
| **Cidade** | Belo Horizonte, MG, Brasil |
| **ORCID** | [0000-0001-5423-3596](https://orcid.org/0000-0001-5423-3596) |
| **Lattes** | http://lattes.cnpq.br/5413779633365231 |
| **LinkedIn** | https://www.linkedin.com/in/diocelio/ |
| **Site** | https://dioceliogoulart.com.br |

Para reportar bugs, sugerir melhorias ou compartilhar exemplos de uso: abra uma
[Issue](https://github.com/professordyx/qda-integrated-report/issues) no GitHub.

---

## 📦 Instalar a skill `qda-integrated-report`

> A skill em si vive em [`qda-integrated-report/`](qda-integrated-report/) (com
> `SKILL.md`, `assets/`, `references/` e `scripts/`). Escolha sua plataforma abaixo.

<details open>
<summary><b>🟣 Claude (Claude.ai, Claude Code, Claude Desktop / Cowork)</b></summary>

**Claude.ai (upload de skill empacotada):**
1. Clone ou baixe este repositório.
2. Compacte a pasta da skill em `.zip`/`.skill`:
   ```bash
   cd qda-integrated-report
   zip -r ../qda-integrated-report.skill . -x "*.pyc" -x "__pycache__/*"
   cd ..
   ```
3. Acesse **claude.ai → Settings → Skills → Upload Skill** e envie o arquivo
   `qda-integrated-report.skill` (ou use diretamente o arquivo
   [`qda-integrated-report.skill`](.) já empacotado, se presente na raiz do repo).
4. Ative o toggle da skill.

**Claude Code (CLI) — diretório local:**
```bash
mkdir -p ~/.claude/skills/qda-integrated-report
cp -r qda-integrated-report/* ~/.claude/skills/qda-integrated-report/
# opcional, versionado com o projeto:
mkdir -p .claude/skills/qda-integrated-report && cp -r qda-integrated-report/* .claude/skills/qda-integrated-report/
```
Reinicie a sessão. A skill é ativada automaticamente quando o pedido combina com a
`description` do frontmatter de `SKILL.md` (ex.: "análise de conteúdo", "análise de
discurso", "simular IRaMuTeQ/ATLAS.ti/MAXQDA", "CHD Reinert").

**Claude.ai (Projects / Cowork) — via UI:**
1. Acesse **Configurações → Capacidades (Skills) → Nova skill**.
2. Cole o conteúdo de [`qda-integrated-report/SKILL.md`](qda-integrated-report/SKILL.md)
   (mantenha o frontmatter `name`/`description`/`version`/`author` no topo).
3. Salve. A skill fica disponível nas conversas desse projeto/workspace.

</details>

<details open>
<summary><b>⚫ Codex (Codex CLI / IDE)</b></summary>

1. Copie a pasta da skill para o diretório de skills do Codex:
   ```bash
   mkdir -p ~/.codex/skills/qda-integrated-report
   cp -r qda-integrated-report/* ~/.codex/skills/qda-integrated-report/
   ```
2. Se o seu projeto usa `AGENTS.md`, referencie a skill lá:
   ```md
   ## Skills
   - qda-integrated-report: ver .codex/skills/qda-integrated-report/SKILL.md — usar
     para análise qualitativa integrada (conteúdo + discurso) de transcrições,
     relatório HTML único WCAG 2.1 AA.
   ```
3. Reinicie a sessão do Codex. As skills carregam nativamente e ativam quando o pedido
   do usuário combina com a descrição da skill.

> Nomes de diretório podem variar conforme a versão do Codex CLI — confirme em
> `codex --help` ou na documentação local se `~/.codex/skills/` não existir.

</details>

<details open>
<summary><b>🔵 Manus</b></summary>

1. No Manus, abra **Configurações → Conhecimento (Knowledge)** ou **Skills** (o nome
   exato do menu pode variar conforme a versão do produto).
2. Crie uma nova entrada/skill e cole o conteúdo de
   [`qda-integrated-report/SKILL.md`](qda-integrated-report/SKILL.md) como instrução
   persistente — use `qda-integrated-report` como nome/identificador.
3. Se o Manus suportar anexos, envie também os arquivos de `assets/` e `references/`
   para que a skill tenha acesso à paleta WCAG, ao template HTML e às referências APA 7.
4. Associe a skill ao workspace ou tarefa relevante (ou marque como global, se
   disponível).
5. Salve e teste com: *"Aplique a skill qda-integrated-report sobre esta transcrição,
   finalidade acadêmica, idioma português."*

</details>

### ✅ Verificação da instalação

Envie um pequeno trecho de texto qualitativo e peça: *"Aplique a skill
qda-integrated-report sobre este corpus, finalidade A, idioma português."* A skill deve
perguntar os parâmetros que faltam e depois gerar o HTML em três camadas.

### 🗑️ Desinstalação

- **Claude.ai:** Settings → Skills → clique na skill → Delete.
- **Claude Code / Codex:** `rm -rf ~/.claude/skills/qda-integrated-report`
  (ou `~/.codex/skills/qda-integrated-report`).

Mais cenários de instalação (incluindo contribuição/desenvolvimento) em
[`docs/installation.md`](docs/installation.md).

---

## 🗂️ Estrutura do repositório

```
.
├── README.md · README.en.md · README.es.md   # este arquivo, em 3 idiomas
├── LICENSE                       # CC BY 4.0 completa
├── CITATION.cff                  # citação estruturada (Zenodo/GitHub)
├── CHANGELOG.md                  # histórico de versões
├── CONTRIBUTING.md               # como contribuir
├── CODE_OF_CONDUCT.md            # Contributor Covenant v2.1
├── setup.sh                      # inicialização Git para push
├── .github/                      # templates de issue/PR
├── docs/                         # documentação técnica expandida
│   ├── index.md  ├── architecture.md  ├── installation.md
│   ├── usage.md  ├── methodology.md  ├── references_apa7.md
│   ├── faq.md    └── roadmap.md
└── qda-integrated-report/        # 📦 a skill em si (empacotável)
    ├── SKILL.md                  # entrypoint com workflow completo
    ├── assets/                   # paleta WCAG AA, template HTML
    ├── references/               # tradições teóricas, critérios de qualidade
    └── scripts/wcag_contrast_check.py
```

---

## 🔀 Diferenciação epistemológica: princípio de design

A skill implementa uma **regra dura**: as tradições da análise de discurso não podem
ser fundidas.

Pêcheux pergunta *de que posição ideológica se enuncia*. Fairclough pergunta *como o
texto realiza relações de poder*. Foucault pergunta *que regime de verdade torna esses
enunciados possíveis*. Suas inferências não se substituem nem se somam: revelam
objetos diferentes do mesmo material.

Por isso, a Camada 3 aparece em três subseções separadas com etiquetas visuais
distintas, e a síntese integradora resiste explicitamente à fusão. Justificativa
detalhada em
[`qda-integrated-report/references/discourse_analysis_traditions.md`](qda-integrated-report/references/discourse_analysis_traditions.md).

---

## ⚠️ Limites declarados

A skill produz **simulações conceituais** das visualizações geradas por IRaMuTeQ,
ATLAS.ti, MAXQDA e NVivo. **Não substitui execução em software dedicado:**

- A CHD não é calculada por iteração de χ² (algoritmo Reinert original), mas
  reconstruída conceitualmente; toda figura recebe `[reprodução conceitual]` quando o
  software real não foi executado.
- Codificação por codificador único — α de Krippendorff não é calculado; recomenda-se
  recodificação de 25–30% do corpus por segundo pesquisador.
- Corpora menores que 10.000 palavras produzem CHD com estabilidade reduzida.

Cada relatório inclui uma seção obrigatória de **Limitações e ceticismo
epistemológico** e, quando aplicável, um bloco reflexivo ao pesquisador-participante.

---

## 📝 Como citar

```
Goulart, D. D. (2026). QDA Integrated Report: skill de análise qualitativa integrada
para relatórios HTML (Versão 2.0.0-metodologia) [Software].
https://github.com/professordyx/qda-integrated-report
```

BibTeX:
```bibtex
@software{goulart_qda_2026,
  author       = {Goulart, Diocélio Dornela},
  title        = {{QDA Integrated Report: skill de análise
                   qualitativa integrada para relatórios HTML}},
  year         = {2026},
  version      = {2.0.0-metodologia},
  url          = {https://github.com/professordyx/qda-integrated-report},
  license      = {CC-BY-4.0}
}
```

Ver [`CITATION.cff`](CITATION.cff) para o registro estruturado (GitHub renderiza
automaticamente em "Cite this repository").

---

## ⚖️ Licença

[CC BY 4.0](LICENSE) © 2026 Diocélio Dornela Goulart. Uso livre, inclusive comercial,
mediante atribuição do crédito ao autor, link para a licença e indicação de mudanças.

## 🤝 Como contribuir

Contribuições são bem-vindas: novas visualizações, novas tradições teóricas, exemplos
de aplicação em campos diversos, correções de referências APA 7. Ver
[`CONTRIBUTING.md`](CONTRIBUTING.md).
