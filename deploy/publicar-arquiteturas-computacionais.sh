#!/usr/bin/env bash
# Publica o dashboard "Arquiteturas Computacionais" em um site gerenciado pelo aaPanel.
#
# Uso (no terminal da VPS, como root ou via sudo):
#   bash publicar-arquiteturas-computacionais.sh [caminho/para/index.html]
#
# Se o caminho do arquivo não for informado, o script procura por "index.html"
# no mesmo diretório em que ele próprio está.

set -euo pipefail

DOMINIO="projetos.dioceliogoulart.com.br"
SUBPASTA="arquiteturas-computacionais"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ORIGEM="${1:-$SCRIPT_DIR/$SUBPASTA/index.html}"

if [[ ! -f "$ORIGEM" ]]; then
  echo "ERRO: arquivo de origem não encontrado: $ORIGEM" >&2
  exit 1
fi

# --- 1. Descobrir o document root do site -----------------------------------
# Ordem de tentativa: banco do aaPanel -> vhost nginx -> vhost apache -> padrão.
DOCROOT=""

if [[ -f /www/server/panel/data/default.db ]] && command -v sqlite3 >/dev/null 2>&1; then
  DOCROOT="$(sqlite3 /www/server/panel/data/default.db \
    "SELECT path FROM sites WHERE name='$DOMINIO' LIMIT 1;" 2>/dev/null || true)"
fi

if [[ -z "$DOCROOT" && -f "/www/server/panel/vhost/nginx/$DOMINIO.conf" ]]; then
  DOCROOT="$(grep -m1 -E '^\s*root\s+' "/www/server/panel/vhost/nginx/$DOMINIO.conf" \
    | sed -E 's/^\s*root\s+//; s/;\s*$//' || true)"
fi

if [[ -z "$DOCROOT" && -f "/www/server/panel/vhost/apache/$DOMINIO.conf" ]]; then
  DOCROOT="$(grep -m1 -E '^\s*DocumentRoot\s+' "/www/server/panel/vhost/apache/$DOMINIO.conf" \
    | sed -E 's/^\s*DocumentRoot\s+//; s/"//g' || true)"
fi

if [[ -z "$DOCROOT" && -d "/www/wwwroot/$DOMINIO" ]]; then
  DOCROOT="/www/wwwroot/$DOMINIO"
fi

if [[ -z "$DOCROOT" || ! -d "$DOCROOT" ]]; then
  echo "ERRO: não foi possível determinar o document root de $DOMINIO." >&2
  echo "Informe-o manualmente editando a variável DOCROOT neste script." >&2
  exit 1
fi

echo "Document root detectado: $DOCROOT"

# --- 2. Criar a subpasta ------------------------------------------------------
DESTINO="$DOCROOT/$SUBPASTA"
mkdir -p "$DESTINO"

# --- 3. Copiar o arquivo como index.html -------------------------------------
cp "$ORIGEM" "$DESTINO/index.html"

# --- 4. Ajustar dono e permissões iguais ao restante do site ------------------
# Herda o dono do próprio document root, em vez de assumir "www:www".
DONO="$(stat -c '%U:%G' "$DOCROOT")"
chown -R "$DONO" "$DESTINO"
chmod 755 "$DESTINO"
chmod 644 "$DESTINO/index.html"

echo "Publicado em: $DESTINO/index.html"
ls -l "$DESTINO"

# --- 5. Verificar via HTTP ----------------------------------------------------
echo
echo "Verificação HTTP:"
curl -I -sS -L "https://$DOMINIO/$SUBPASTA/" | head -20
