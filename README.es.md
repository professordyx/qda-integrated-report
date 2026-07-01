<div align="center">

# 🧠 QDA Integrated Report
### Skill de análisis cualitativo integrado para informes HTML

[![Licencia](https://img.shields.io/badge/licencia-CC%20BY%204.0-blue?style=flat-square)](LICENSE)
[![Versión](https://img.shields.io/badge/versi%C3%B3n-2.0.0--metodologia-6f42c1?style=flat-square)](CHANGELOG.md)
[![Formato](https://img.shields.io/badge/formato-Claude%20Skill-8A2BE2?style=flat-square)](https://docs.claude.com/en/docs/skills)
[![WCAG](https://img.shields.io/badge/accesibilidad-WCAG%202.1%20AA-2ea44f?style=flat-square)](qda-integrated-report/scripts/wcag_contrast_check.py)
[![Autor](https://img.shields.io/badge/autor-Dr.%20Dioc%C3%A9lio%20Dornela%20Goulart-informational?style=flat-square)](https://orcid.org/0000-0001-5423-3596)
[![ORCID](https://img.shields.io/badge/ORCID-0000--0001--5423--3596-a6ce39?style=flat-square&logo=orcid&logoColor=white)](https://orcid.org/0000-0001-5423-3596)

[🇧🇷 Português](README.md) &nbsp;·&nbsp; 🇪🇸 **Español** &nbsp;·&nbsp; [🇬🇧 English](README.en.md)

</div>

---

**QDA Integrated Report** es una skill para Claude (Anthropic) que produce un
**informe HTML único, autocontenido y responsive de análisis cualitativo** a partir de
transcripciones de entrevistas individuales, grupos focales o sesiones de discusión —
aplicable a cualquier campo empírico (salud, educación, política pública, gestión,
sociología, comunicación).

> 🎓 Autoría: **Prof. Dr. Diocélio Dornela Goulart** — Doctor en Administración (PUC
> Minas, tesis defendida en agosto de 2025) · Fundação Dom Cabral (FDC). Distribuida
> bajo **CC BY 4.0**.

---

## 🧬 Qué hace la skill

Ejecuta tres capas analíticas integradas sobre una transcripción, cada una declarando
explícitamente la tradición epistemológica movilizada:

| Capa | Inspiración | Salidas visuales |
|---|---|---|
| 1️⃣ **Estadística textual lexicográfica** | IRaMuTeQ (método Reinert, 1990) | Nube ilustrativa, gráfico de barras de especificidades, grafo de similitud, dendrograma de la CHD, dispersión del AFC |
| 2️⃣ **Codificación axial y selectiva** | ATLAS.ti, MAXQDA, NVivo — vía Bardin (2016), Krippendorff (2018), Mayring (2014) | Códigos abiertos, mapa conceptual, heatmap código × documento, Sankey de coocurrencias |
| 3️⃣ **Análisis crítico del discurso** | Pêcheux/Orlandi, Fairclough/Wodak/van Dijk, Foucault (diferenciados) | Red de formaciones discursivas, matriz de transitividad y modalidad, regímenes de verdad |

Las tres tradiciones de análisis del discurso **no se funden** — la coexistencia
epistemológica se explicita en subsecciones separadas, nunca triangulada. El informe
sigue **WCAG 2.1 AA**, referencias **APA 7** verificables con DOI/ISBN, y pasa por una
lista de autoevaluación metodológica obligatoria antes de la entrega.

---

## ✨ Novedades de la v2.0.0-metodologia

- **Pseudonimización estandarizada** (Tracy, 2020) — `Moderador`, `Participante-1…N`,
  `Org-A…N`, indicadores funcionales (`ciudad-sede`, `producto-ancla`).
- **Glosario de variantes léxicas** para corpus multilingüe automatizado (PT-ES-EN),
  cubriendo STT mishearing, préstamo léxico y code-switching.
- **Marcado obligatorio `[reproducción conceptual]`** en las figuras de la Capa 1
  cuando el software real (IRaMuTeQ, etc.) no fue ejecutado.
- **Nota reflexiva al investigador-practicante** para investigación-acción,
  investigación docente y consultoría académica (Lincoln & Guba, 1985; Tracy, 2020).
- **Carga bajo demanda** de las bibliotecas de visualización (ECharts, wordcloud,
  Cytoscape.js, D3, Plotly).
- **Bloque bilingüe paralelo** y **tarjeta de recomendación por entidad** (90 días /
  12 meses / 36 meses) para entregas consultivas.

Historial completo en [`CHANGELOG.md`](CHANGELOG.md).

---

## 👤 Autoría y contacto

| | |
|---|---|
| **Nombre** | Prof. Dr. Diocélio Dornela Goulart |
| **Correo electrónico** | diocelio.goulart@educ.fdc.org.br |
| **Institución de vínculo** | Fundação Dom Cabral (FDC) — Professor Core Faculty Associate |
| **Titulación** | Doctor en Administración — PUC Minas (tesis defendida en agosto de 2025) |
| **Investigación** | Posdoctorado en modelos predictivos e IA — UNESP · Becario de Productividad CNPq |
| **Ciudad** | Belo Horizonte, MG, Brasil |
| **ORCID** | [0000-0001-5423-3596](https://orcid.org/0000-0001-5423-3596) |
| **Lattes** | http://lattes.cnpq.br/5413779633365231 |
| **LinkedIn** | https://www.linkedin.com/in/diocelio/ |
| **Sitio web** | https://dioceliogoulart.com.br |

Para reportar errores, sugerir mejoras o compartir ejemplos de uso: abra un
[Issue](https://github.com/professordyx/qda-integrated-report/issues) en GitHub.

---

## 📦 Instalar la skill `qda-integrated-report`

> La skill en sí vive en [`qda-integrated-report/`](qda-integrated-report/) (con
> `SKILL.md`, `assets/`, `references/` y `scripts/`). Elija su plataforma abajo.

<details open>
<summary><b>🟣 Claude (Claude.ai, Claude Code, Claude Desktop / Cowork)</b></summary>

**Claude.ai (subida de skill empaquetada):**
1. Clone o descargue este repositorio.
2. Comprima la carpeta de la skill en `.zip`/`.skill`:
   ```bash
   cd qda-integrated-report
   zip -r ../qda-integrated-report.skill . -x "*.pyc" -x "__pycache__/*"
   cd ..
   ```
3. Vaya a **claude.ai → Settings → Skills → Upload Skill** y suba
   `qda-integrated-report.skill` (o use directamente el archivo
   [`qda-integrated-report.skill`](.) ya empaquetado, si está presente en la raíz del
   repo).
4. Active el interruptor de la skill.

**Claude Code (CLI) — directorio local:**
```bash
mkdir -p ~/.claude/skills/qda-integrated-report
cp -r qda-integrated-report/* ~/.claude/skills/qda-integrated-report/
# opcional, skill de proyecto (versionada con el repo):
mkdir -p .claude/skills/qda-integrated-report && cp -r qda-integrated-report/* .claude/skills/qda-integrated-report/
```
Reinicie la sesión. La skill se activa automáticamente cuando la solicitud coincide
con la `description` del frontmatter de `SKILL.md` (p. ej., "análisis de contenido",
"análisis del discurso", "simular IRaMuTeQ/ATLAS.ti/MAXQDA", "CHD Reinert").

**Claude.ai (Projects / Cowork) — vía interfaz:**
1. Vaya a **Configuración → Capacidades (Skills) → Nueva skill**.
2. Pegue el contenido de
   [`qda-integrated-report/SKILL.md`](qda-integrated-report/SKILL.md) (mantenga el
   frontmatter `name`/`description`/`version`/`author` al inicio).
3. Guarde. La skill quedará disponible en las conversaciones de ese proyecto/espacio
   de trabajo.

</details>

<details open>
<summary><b>⚫ Codex (Codex CLI / IDE)</b></summary>

1. Copie la carpeta de la skill al directorio de skills de Codex:
   ```bash
   mkdir -p ~/.codex/skills/qda-integrated-report
   cp -r qda-integrated-report/* ~/.codex/skills/qda-integrated-report/
   ```
2. Si su proyecto usa `AGENTS.md`, referencie la skill allí:
   ```md
   ## Skills
   - qda-integrated-report: ver .codex/skills/qda-integrated-report/SKILL.md — usar
     para análisis cualitativo integrado (contenido + discurso) de transcripciones,
     informe HTML único WCAG 2.1 AA.
   ```
3. Reinicie la sesión de Codex. Las skills se cargan de forma nativa y se activan
   cuando la solicitud del usuario coincide con la descripción de la skill.

> Los nombres de directorio pueden variar según la versión de Codex CLI — confirme con
> `codex --help` o en la documentación local si `~/.codex/skills/` no existe.

</details>

<details open>
<summary><b>🔵 Manus</b></summary>

1. En Manus, abra **Configuración → Conocimiento (Knowledge)** o **Skills** (el
   nombre exacto del menú puede variar según la versión del producto).
2. Cree una nueva entrada/skill y pegue el contenido de
   [`qda-integrated-report/SKILL.md`](qda-integrated-report/SKILL.md) como instrucción
   persistente — use `qda-integrated-report` como nombre/identificador.
3. Si Manus admite adjuntos, suba también los archivos de `assets/` y `references/`
   para que la skill tenga acceso a la paleta WCAG, la plantilla HTML y las
   referencias APA 7.
4. Asocie la skill al espacio de trabajo o tarea correspondiente (o márquela como
   global, si está disponible).
5. Guarde y pruebe con: *"Aplica la skill qda-integrated-report a esta transcripción,
   finalidad académica, idioma español."*

</details>

### ✅ Verificación de la instalación

Envíe un breve fragmento de texto cualitativo y pida: *"Aplica la skill
qda-integrated-report a este corpus, finalidad A, idioma español."* La skill debe
preguntar los parámetros faltantes y luego generar la salida HTML en tres capas.

### 🗑️ Desinstalación

- **Claude.ai:** Settings → Skills → clic en la skill → Delete.
- **Claude Code / Codex:** `rm -rf ~/.claude/skills/qda-integrated-report`
  (o `~/.codex/skills/qda-integrated-report`).

Más escenarios de instalación (incluida contribución/desarrollo) en
[`docs/installation.md`](docs/installation.md).

---

## 🗂️ Estructura del repositorio

```
.
├── README.md · README.en.md · README.es.md   # este archivo, en 3 idiomas
├── LICENSE                       # texto completo CC BY 4.0
├── CITATION.cff                  # citación estructurada (Zenodo/GitHub)
├── CHANGELOG.md                  # historial de versiones
├── CONTRIBUTING.md               # cómo contribuir
├── CODE_OF_CONDUCT.md            # Contributor Covenant v2.1
├── setup.sh                      # ayudante de inicialización Git para el push
├── .github/                      # plantillas de issue/PR
├── docs/                         # documentación técnica ampliada
│   ├── index.md  ├── architecture.md  ├── installation.md
│   ├── usage.md  ├── methodology.md  ├── references_apa7.md
│   ├── faq.md    └── roadmap.md
└── qda-integrated-report/        # 📦 la skill en sí (empaquetable)
    ├── SKILL.md                  # punto de entrada con el flujo completo
    ├── assets/                   # paleta WCAG AA, plantilla HTML
    ├── references/               # tradiciones teóricas, criterios de calidad
    └── scripts/wcag_contrast_check.py
```

---

## 🔀 Diferenciación epistemológica: principio de diseño

La skill aplica una **regla dura**: las tradiciones del análisis del discurso no
pueden fundirse.

Pêcheux pregunta *desde qué posición ideológica se enuncia*. Fairclough pregunta *cómo
el texto realiza relaciones de poder*. Foucault pregunta *qué régimen de verdad hace
posibles esos enunciados*. Sus inferencias no se sustituyen ni se suman: revelan
objetos distintos del mismo material.

Por ello, la Capa 3 aparece en tres subsecciones separadas con etiquetas visuales
distintas, y la síntesis integradora resiste explícitamente la fusión. Justificación
detallada en
[`qda-integrated-report/references/discourse_analysis_traditions.md`](qda-integrated-report/references/discourse_analysis_traditions.md).

---

## ⚠️ Límites declarados

La skill produce **simulaciones conceptuales** de las visualizaciones generadas por
IRaMuTeQ, ATLAS.ti, MAXQDA y NVivo. **No sustituye la ejecución en software dedicado:**

- La CHD no se calcula por iteración de χ² entre clases (algoritmo Reinert original),
  sino que se reconstruye conceptualmente; toda figura recibe `[reproducción
  conceptual]` cuando el software real no fue ejecutado.
- Codificación por un único codificador — no se calcula el α de Krippendorff; se
  recomienda recodificar el 25–30% del corpus con un segundo investigador.
- Corpus menores a 10.000 palabras producen una CHD con estabilidad estadística
  reducida.

Cada informe incluye una sección obligatoria de **Limitaciones y escepticismo
epistemológico** y, cuando corresponde, un bloque reflexivo para el
investigador-practicante.

---

## 📝 Cómo citar

```
Goulart, D. D. (2026). QDA Integrated Report: skill de análise qualitativa integrada
para relatórios HTML (Versión 2.0.0-metodologia) [Software].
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

Vea [`CITATION.cff`](CITATION.cff) para el registro estructurado (GitHub lo renderiza
automáticamente como "Cite this repository").

---

## ⚖️ Licencia

[CC BY 4.0](LICENSE) © 2026 Diocélio Dornela Goulart. Uso libre, incluso comercial,
mediante atribución del crédito al autor, enlace a la licencia e indicación de
cambios.

## 🤝 Cómo contribuir

Las contribuciones son bienvenidas: nuevas visualizaciones, nuevas tradiciones
teóricas, ejemplos de aplicación en campos diversos, correcciones de referencias
APA 7. Vea [`CONTRIBUTING.md`](CONTRIBUTING.md).
