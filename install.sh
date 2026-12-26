#!/usr/bin/env bash
# Instalador de Profesor para OpenCode V2.
# - Clona o actualiza el repo (por defecto en ~/Projects/aprender).
# - Instala el agente global en ~/.config/opencode/agents/profesor.md.
# - Crea los archivos personales de profesor/ desde plantillas si faltan.
# - Prepara el entorno Python con uv (si está disponible).
set -euo pipefail

REPO_URL="https://github.com/sazazardev/aprender.git"
DEFAULT_DIR="${APRENDER_DIR:-$HOME/Projects/aprender}"
OPENCODE_CONFIG="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
AGENTS_DIR="$OPENCODE_CONFIG/agents"
BACKUPS_DIR="$OPENCODE_CONFIG/backups"
FECHA="$(date +%F)"

info() { printf '  %s\n' "$*"; }

# 1. Localizar o clonar el repo
if [[ -n "${BASH_SOURCE[0]:-}" && -f "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/agent/profesor.md" ]]; then
  REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
elif [[ -f "$PWD/agent/profesor.md" && -f "$PWD/AGENTS.md" ]]; then
  REPO_DIR="$PWD"
else
  REPO_DIR="$DEFAULT_DIR"
  if [[ -d "$REPO_DIR/.git" ]]; then
    info "Actualizando repo en $REPO_DIR..."
    git -C "$REPO_DIR" pull --ff-only
  elif [[ -e "$REPO_DIR" ]]; then
    echo "ERROR: $REPO_DIR existe y no es un clon git. Define APRENDER_DIR con otra ruta." >&2
    exit 1
  else
    info "Clonando $REPO_URL en $REPO_DIR..."
    mkdir -p "$(dirname "$REPO_DIR")"
    git clone "$REPO_URL" "$REPO_DIR"
  fi
fi

echo "==> Aprender en: $REPO_DIR"

# 2. Instalar agente global profesor (sustituye la ruta por la del repo)
mkdir -p "$AGENTS_DIR"
DEST_AGENT="$AGENTS_DIR/profesor.md"
TMP_AGENT="$(mktemp)"
trap 'rm -f "$TMP_AGENT"' EXIT
ESCAPED="${REPO_DIR//&/\\&}"
ESCAPED="${ESCAPED//|/\\|}"
sed "s|~/Projects/aprender|$ESCAPED|g" "$REPO_DIR/agent/profesor.md" > "$TMP_AGENT"
if [[ -f "$DEST_AGENT" ]] && ! cmp -s "$TMP_AGENT" "$DEST_AGENT"; then
  mkdir -p "$BACKUPS_DIR"
  cp "$DEST_AGENT" "$BACKUPS_DIR/profesor.md.bak-$(date +%Y%m%d-%H%M%S)"
fi
install -m 644 "$TMP_AGENT" "$DEST_AGENT"
info "Agente instalado: $DEST_AGENT"

# 3. Archivos personales desde plantillas (sin sobrescribir los existentes)
mkdir -p "$REPO_DIR/profesor"
for f in CONTEXTO PREFERENCIAS MEMORIA IDIOMAS HISTORIAL; do
  dst="$REPO_DIR/profesor/$f.md"
  src="$REPO_DIR/plantillas/profesor/$f.md"
  if [[ ! -e "$dst" && -f "$src" ]]; then
    sed "s|{{FECHA}}|$FECHA|g" "$src" > "$dst"
    info "Creado profesor/$f.md desde plantilla"
  fi
done

# 4. Entorno Python (opcional pero recomendado)
if command -v uv >/dev/null 2>&1; then
  (cd "$REPO_DIR" && uv sync --quiet) && info "Entorno Python listo (uv)"
else
  echo "  ! uv no está instalado: instálalo para las simulaciones Python (https://docs.astral.sh/uv/)" >&2
fi

# 5. Siguientes pasos
cat <<EOF

Listo. Abre OpenCode en el repo:

  cd "$REPO_DIR" && opencode

El agente por defecto será Profesor. Prueba:
  /explicar por qué se conserva la energía
  /modelo deepseek-v4.1-flash
  /idioma inglés conversación A2
EOF
