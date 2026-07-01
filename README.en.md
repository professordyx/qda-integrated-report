<div align="center">

# 🧠 QDA Integrated Report
### Integrated qualitative-analysis skill for HTML reports

[![License](https://img.shields.io/badge/license-CC%20BY%204.0-blue?style=flat-square)](LICENSE)
[![Version](https://img.shields.io/badge/version-2.0.0--metodologia-6f42c1?style=flat-square)](CHANGELOG.md)
[![Format](https://img.shields.io/badge/format-Claude%20Skill-8A2BE2?style=flat-square)](https://docs.claude.com/en/docs/skills)
[![WCAG](https://img.shields.io/badge/accessibility-WCAG%202.1%20AA-2ea44f?style=flat-square)](qda-integrated-report/scripts/wcag_contrast_check.py)
[![Author](https://img.shields.io/badge/author-Dr.%20Dioc%C3%A9lio%20Dornela%20Goulart-informational?style=flat-square)](https://orcid.org/0000-0001-5423-3596)
[![ORCID](https://img.shields.io/badge/ORCID-0000--0001--5423--3596-a6ce39?style=flat-square&logo=orcid&logoColor=white)](https://orcid.org/0000-0001-5423-3596)

[🇧🇷 Português](README.md) &nbsp;·&nbsp; [🇪🇸 Español](README.es.md) &nbsp;·&nbsp; 🇬🇧 **English**

</div>

---

**QDA Integrated Report** is a skill for Claude (Anthropic) that produces a **single,
self-contained, responsive HTML qualitative-analysis report** from individual
interview, focus-group, or discussion-session transcripts — applicable to any
empirical field (health, education, public policy, management, sociology,
communication).

> 🎓 Authorship: **Prof. Dr. Diocélio Dornela Goulart** — PhD in Business
> Administration (PUC Minas, dissertation defended in August 2025) · Fundação Dom
> Cabral (FDC). Distributed under **CC BY 4.0**.

---

## 🧬 What the skill does

It runs three integrated analytical layers over a transcript, each explicitly
declaring the epistemological tradition it mobilizes:

| Layer | Inspiration | Visual outputs |
|---|---|---|
| 1️⃣ **Lexicographic textual statistics** | IRaMuTeQ (Reinert method, 1990) | Illustrative word cloud, specificity bar chart, similitude graph, CHD dendrogram, CFA scatter |
| 2️⃣ **Axial and selective coding** | ATLAS.ti, MAXQDA, NVivo — via Bardin (2016), Krippendorff (2018), Mayring (2014) | Open codes, concept map, code × document heatmap, co-occurrence Sankey |
| 3️⃣ **Critical discourse analysis** | Pêcheux/Orlandi, Fairclough/Wodak/van Dijk, Foucault (kept distinct) | Discursive-formation network, transitivity/modality matrix, truth regimes |

The three discourse-analysis traditions are **never merged** — epistemological
coexistence is made explicit in separate subsections, never triangulated away. The
report follows **WCAG 2.1 AA**, verifiable **APA 7** references with DOI/ISBN, and
passes a mandatory methodological self-assessment checklist before delivery.

---

## ✨ What's new in v2.0.0-metodologia

- **Standardized pseudonymization** (Tracy, 2020) — `Moderator`, `Participant-1…N`,
  `Org-A…N`, functional indicators (`host-city`, `anchor-product`).
- **Lexical-variants glossary** for automated multilingual corpora (PT-ES-EN),
  covering STT mishearing, lexical borrowing, and code-switching.
- **Mandatory `[conceptual reproduction]` tagging** on Layer-1 figures when the real
  software (IRaMuTeQ, etc.) wasn't run.
- **Reflexive note to the practitioner-researcher** for action research, teaching
  research, and academic consulting (Lincoln & Guba, 1985; Tracy, 2020).
- **On-demand loading** of visualization libraries (ECharts, wordcloud, Cytoscape.js,
  D3, Plotly).
- **Parallel bilingual block** and **entity recommendation card** (90 days / 12
  months / 36 months) for consulting deliverables.

Full history in [`CHANGELOG.md`](CHANGELOG.md).

---

## 👤 Authorship and contact

| | |
|---|---|
| **Name** | Prof. Dr. Diocélio Dornela Goulart |
| **E-mail** | diocelio.goulart@educ.fdc.org.br |
| **Affiliation** | Fundação Dom Cabral (FDC) — Core Faculty Associate Professor |
| **Degree** | PhD in Business Administration — PUC Minas (defended August 2025) |
| **Research** | Postdoctoral research in predictive models and AI — UNESP · CNPq Productivity Fellow |
| **City** | Belo Horizonte, MG, Brazil |
| **ORCID** | [0000-0001-5423-3596](https://orcid.org/0000-0001-5423-3596) |
| **Lattes** | http://lattes.cnpq.br/5413779633365231 |
| **LinkedIn** | https://www.linkedin.com/in/diocelio/ |
| **Website** | https://dioceliogoulart.com.br |

To report bugs, suggest improvements, or share usage examples: open an
[Issue](https://github.com/professordyx/qda-integrated-report/issues) on GitHub.

---

## 📦 Install the `qda-integrated-report` skill

> The skill itself lives in [`qda-integrated-report/`](qda-integrated-report/) (with
> `SKILL.md`, `assets/`, `references/`, and `scripts/`). Pick your platform below.

<details open>
<summary><b>🟣 Claude (Claude.ai, Claude Code, Claude Desktop / Cowork)</b></summary>

**Claude.ai (packaged-skill upload):**
1. Clone or download this repository.
2. Zip the skill folder into `.zip`/`.skill`:
   ```bash
   cd qda-integrated-report
   zip -r ../qda-integrated-report.skill . -x "*.pyc" -x "__pycache__/*"
   cd ..
   ```
3. Go to **claude.ai → Settings → Skills → Upload Skill** and upload
   `qda-integrated-report.skill` (or use the already-packaged
   [`qda-integrated-report.skill`](.) file if present at the repo root).
4. Toggle the skill on.

**Claude Code (CLI) — local directory:**
```bash
mkdir -p ~/.claude/skills/qda-integrated-report
cp -r qda-integrated-report/* ~/.claude/skills/qda-integrated-report/
# optional, project-scoped (versioned with the repo):
mkdir -p .claude/skills/qda-integrated-report && cp -r qda-integrated-report/* .claude/skills/qda-integrated-report/
```
Restart your session. The skill activates automatically whenever a request matches
the `description` in `SKILL.md`'s frontmatter (e.g. "content analysis", "discourse
analysis", "simulate IRaMuTeQ/ATLAS.ti/MAXQDA", "Reinert CHD").

**Claude.ai (Projects / Cowork) — via UI:**
1. Go to **Settings → Capabilities (Skills) → New skill**.
2. Paste the contents of
   [`qda-integrated-report/SKILL.md`](qda-integrated-report/SKILL.md) (keep the
   `name`/`description`/`version`/`author` frontmatter at the top).
3. Save. The skill becomes available in that project's/workspace's conversations.

</details>

<details open>
<summary><b>⚫ Codex (Codex CLI / IDE)</b></summary>

1. Copy the skill folder into Codex's skills directory:
   ```bash
   mkdir -p ~/.codex/skills/qda-integrated-report
   cp -r qda-integrated-report/* ~/.codex/skills/qda-integrated-report/
   ```
2. If your project uses `AGENTS.md`, reference the skill there:
   ```md
   ## Skills
   - qda-integrated-report: see .codex/skills/qda-integrated-report/SKILL.md — use for
     integrated qualitative analysis (content + discourse) of transcripts, single
     WCAG 2.1 AA HTML report.
   ```
3. Restart your Codex session. Skills load natively and activate when the user's
   request matches the skill's description.

> Directory names may vary by Codex CLI version — check `codex --help` or your local
> docs if `~/.codex/skills/` doesn't exist.

</details>

<details open>
<summary><b>🔵 Manus</b></summary>

1. In Manus, open **Settings → Knowledge** or **Skills** (the exact menu name may vary
   by product version).
2. Create a new entry/skill and paste the contents of
   [`qda-integrated-report/SKILL.md`](qda-integrated-report/SKILL.md) as a persistent
   instruction — use `qda-integrated-report` as the name/identifier.
3. If Manus supports attachments, also upload the `assets/` and `references/` files so
   the skill can access the WCAG palette, HTML template, and APA 7 references.
4. Attach the skill to the relevant workspace or task (or mark it global, if
   available).
5. Save and test with: *"Apply the qda-integrated-report skill to this transcript,
   academic purpose, Portuguese language."*

</details>

### ✅ Verifying the installation

Send a short qualitative text excerpt and ask: *"Apply the qda-integrated-report skill
to this corpus, purpose A, Portuguese language."* The skill should ask for the missing
parameters and then generate the three-layer HTML output.

### 🗑️ Uninstalling

- **Claude.ai:** Settings → Skills → click the skill → Delete.
- **Claude Code / Codex:** `rm -rf ~/.claude/skills/qda-integrated-report`
  (or `~/.codex/skills/qda-integrated-report`).

More installation scenarios (including contributing/development) in
[`docs/installation.md`](docs/installation.md).

---

## 🗂️ Repository structure

```
.
├── README.md · README.en.md · README.es.md   # this file, in 3 languages
├── LICENSE                       # full CC BY 4.0 text
├── CITATION.cff                  # structured citation (Zenodo/GitHub)
├── CHANGELOG.md                  # version history
├── CONTRIBUTING.md               # how to contribute
├── CODE_OF_CONDUCT.md            # Contributor Covenant v2.1
├── setup.sh                      # Git init helper for pushing
├── .github/                      # issue/PR templates
├── docs/                         # expanded technical documentation
│   ├── index.md  ├── architecture.md  ├── installation.md
│   ├── usage.md  ├── methodology.md  ├── references_apa7.md
│   ├── faq.md    └── roadmap.md
└── qda-integrated-report/        # 📦 the skill itself (packageable)
    ├── SKILL.md                  # entrypoint with the full workflow
    ├── assets/                   # WCAG AA palette, HTML template
    ├── references/               # theoretical traditions, quality criteria
    └── scripts/wcag_contrast_check.py
```

---

## 🔀 Epistemological differentiation: a design principle

The skill enforces a **hard rule**: discourse-analysis traditions cannot be merged.

Pêcheux asks *from which ideological position is this uttered*. Fairclough asks *how
does the text enact power relations*. Foucault asks *what regime of truth makes these
statements possible*. Their inferences don't substitute or add up — they reveal
different objects within the same material.

That's why Layer 3 appears in three separate subsections with distinct visual labels,
and the integrative synthesis explicitly resists fusion. Detailed rationale in
[`qda-integrated-report/references/discourse_analysis_traditions.md`](qda-integrated-report/references/discourse_analysis_traditions.md).

---

## ⚠️ Declared limitations

The skill produces **conceptual simulations** of the visualizations generated by
IRaMuTeQ, ATLAS.ti, MAXQDA, and NVivo. **It does not replace running dedicated
software:**

- The CHD is not computed via χ² iteration between classes (the original Reinert
  algorithm), but conceptually reconstructed; every figure gets `[conceptual
  reproduction]` when the real software wasn't run.
- Single-coder coding — Krippendorff's α is not computed; recoding 25–30% of the
  corpus by a second researcher is recommended.
- Corpora under 10,000 words produce a CHD with reduced statistical stability.

Every report includes a mandatory **Limitations and epistemological skepticism**
section and, when applicable, a reflexive block for the practitioner-researcher.

---

## 📝 How to cite

```
Goulart, D. D. (2026). QDA Integrated Report: skill de análise qualitativa integrada
para relatórios HTML (Version 2.0.0-metodologia) [Software].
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

See [`CITATION.cff`](CITATION.cff) for the structured record (GitHub renders it
automatically as "Cite this repository").

---

## ⚖️ License

[CC BY 4.0](LICENSE) © 2026 Diocélio Dornela Goulart. Free use, including commercial,
with attribution to the author, a link to the license, and an indication of changes.

## 🤝 Contributing

Contributions are welcome: new visualizations, new theoretical traditions, usage
examples in diverse fields, APA 7 reference corrections. See
[`CONTRIBUTING.md`](CONTRIBUTING.md).
