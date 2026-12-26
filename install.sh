#!/usr/bin/env bash
# Uso: bash install.sh [es|en]
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
CLAUDE_MD="$CLAUDE_DIR/CLAUDE.md"

IDIOMA="${1:-}"
if [ -z "$IDIOMA" ] && [ -t 0 ]; then
  read -rp "Idioma / Language [es/en] (es): " IDIOMA
fi

case "${IDIOMA:-es}" in
  es) SRC="$REPO";    SKILL="antes-de-tocar" ;;
  en) SRC="$REPO/en"; SKILL="think-before-touch" ;;
  *)  echo "Uso: bash install.sh [es|en]"; exit 1 ;;
esac

# Skill
DEST="$CLAUDE_DIR/skills/$SKILL"
mkdir -p "$DEST"
if [ "$SRC/skills/SKILL.md" -ef "$DEST/SKILL.md" ]; then
  echo "✓ skill $SKILL: ya enlazada a este repo"
else
  cp "$SRC/skills/SKILL.md" "$DEST/SKILL.md"
  echo "✓ skill $SKILL instalada"
fi

# Reglas: si la sección ya está, no se toca (puede tener cambios tuyos)
if grep -qxF "$(head -n 1 "$SRC/global.md")" "$CLAUDE_MD" 2>/dev/null; then
  echo "✓ CLAUDE.md: la sección ya estaba, no se modificó"
else
  if [ -s "$CLAUDE_MD" ]; then
    [ -z "$(tail -c 1 "$CLAUDE_MD")" ] || echo >> "$CLAUDE_MD"
    echo >> "$CLAUDE_MD"
  fi
  cat "$SRC/global.md" >> "$CLAUDE_MD"
  echo "✓ reglas agregadas a $CLAUDE_MD"
fi

echo "Listo. Se aplican desde la próxima sesión de Claude Code."
