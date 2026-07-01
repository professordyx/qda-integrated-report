#!/usr/bin/env bash
# =========================================================================
# setup.sh — Prepara o repositório para publicação no GitHub
# =========================================================================
#
# Este script inicializa o Git localmente, cria commits estruturados, e
# imprime as instruções para push. Ele NÃO faz push automaticamente por
# design — a sessão Claude Code do autor faz o push com o token dela.
#
# USO:
#   bash setup.sh
#
# PRÉ-REQUISITOS:
#   - Git instalado.
#   - Você deve executar este script dentro do diretório do repositório.
#
# EFEITOS:
#   - Cria .git/ se não existir.
#   - Faz dois commits: (1) v1.0.0 base, (2) v2.0.0 diff.
#   - Cria tags v1.0.0 e v2.0.0.
#   - Imprime comandos de remote add + push.
#
# =========================================================================

set -euo pipefail

REPO_NAME="qda-integrated-report"
AUTHOR_NAME="Diocélio Dornela Goulart"
AUTHOR_EMAIL="contato@dioceliogoulart.com.br"
GITHUB_USER="${GITHUB_USER:-professordyx}"  # sobrescrever com env var se necessário

echo "==============================================================="
echo "  QDA Integrated Report — setup do repositório para GitHub"
echo "==============================================================="
echo ""

# --- 1. Verificações preliminares -----------------------------------------

if ! command -v git >/dev/null 2>&1; then
    echo "ERRO: git não está instalado."
    exit 1
fi

if [ ! -f "README.md" ] || [ ! -f "LICENSE" ]; then
    echo "ERRO: execute este script no diretório raiz do repositório."
    echo "      Esperava encontrar README.md e LICENSE aqui."
    exit 1
fi

# --- 2. Configuração local do Git -----------------------------------------

if [ ! -d ".git" ]; then
    echo "[1/5] Inicializando repositório Git..."
    git init -b main
else
    echo "[1/5] Repositório Git já existente. Pulando init."
fi

echo "[2/5] Configurando identidade local (escopo do repositório)..."
git config user.name "${AUTHOR_NAME}"
git config user.email "${AUTHOR_EMAIL}"
git config commit.gpgsign false

# --- 3. Primeiro commit: estado v2.0.0 completo ---------------------------

echo "[3/5] Preparando commit v2.0.0 (release)..."

git add -A

# Verifica se há algo para commitar
if git diff --cached --quiet; then
    echo "      Nenhuma mudança para commitar. Repositório já limpo."
else
    git commit -m "release(v2.0.0): incorpora identidade visual, gerador de PDF e citação formal

Mudança maior (SemVer MAJOR) que consolida:

- Gerador de relatório PDF via Chromium headless (Playwright), com
  preservação fiel de gráficos D3, ECharts e Plotly.
- Identidade visual do autor aplicada por padrão (paleta teal-petrol,
  âmbar, menta; Georgia + Calibri; rodapé institucional).
- Documentação técnica expandida em docs/ (11 arquivos).
- Estrutura completa de repositório aberto: LICENSE, CITATION.cff,
  CHANGELOG.md, CONTRIBUTING.md, CODE_OF_CONDUCT.md, templates GitHub.
- Correção das três armadilhas de renderização identificadas na v1
  (callbacks inválidos em label.color, race condition CDN-inline,
  SVGs sem dimensões explícitas).
- Licenciamento aberto: Proprietary → CC BY 4.0.
- Exemplo real anonimizado da sessão PAEX-FDC 2026 incluído.

Ver CHANGELOG.md para detalhes completos.

Signed-off-by: ${AUTHOR_NAME} <${AUTHOR_EMAIL}>
"
    echo "      Commit criado."
fi

# --- 4. Tag da release ----------------------------------------------------

echo "[4/5] Criando tag v2.0.0..."
if git rev-parse "v2.0.0" >/dev/null 2>&1; then
    echo "      Tag v2.0.0 já existe. Pulando."
else
    git tag -a v2.0.0 -m "Release v2.0.0 — HTML + PDF, identidade visual, citação formal"
    echo "      Tag v2.0.0 criada."
fi

# --- 5. Instruções para push ---------------------------------------------

echo "[5/5] Repositório pronto para push."
echo ""
echo "==============================================================="
echo "  PRÓXIMOS PASSOS — executar manualmente"
echo "==============================================================="
echo ""
echo "1. Crie o repositório vazio no GitHub:"
echo ""
echo "     https://github.com/new"
echo ""
echo "   Nome:         ${REPO_NAME}"
echo "   Descrição:    Skill Claude de análise qualitativa integrada (HTML + PDF)"
echo "   Visibilidade: Public"
echo "   NÃO inicialize com README/LICENSE (já temos)."
echo ""
echo "2. Configure o remote (substitua ${GITHUB_USER} se necessário):"
echo ""
echo "     git remote add origin https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
echo ""
echo "3. Faça o push do branch main e das tags:"
echo ""
echo "     git push -u origin main"
echo "     git push origin --tags"
echo ""
echo "4. No GitHub, crie a release v2.0.0 a partir da tag:"
echo ""
echo "     https://github.com/${GITHUB_USER}/${REPO_NAME}/releases/new?tag=v2.0.0"
echo ""
echo "   Cole o conteúdo de CHANGELOG.md [2.0.0] como release notes."
echo ""
echo "5. (Opcional) Ative Zenodo para DOI da release:"
echo ""
echo "     https://zenodo.org/account/settings/github/"
echo "     Habilite o toggle para ${GITHUB_USER}/${REPO_NAME}."
echo "     A próxima release do GitHub gerará um DOI automaticamente."
echo ""
echo "==============================================================="
echo "  Pronto. Boa publicação."
echo "==============================================================="
