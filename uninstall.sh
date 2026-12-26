#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

for skill in antes-de-tocar think-before-touch; do
  dest="$CLAUDE_DIR/skills/$skill"
  if [ -L "$dest" ]; then
    rm "$dest"   # solo el enlace, no el repo al que apunta
  elif [ -d "$dest" ]; then
    rm -r "$dest"
  else
    continue
  fi
  echo "✓ skill $skill eliminada"
done

# Solo borra el texto exacto que puso install.sh
python3 - "$CLAUDE_DIR/CLAUDE.md" "$REPO/global.md" "$REPO/en/global.md" <<'PY'
import sys
from pathlib import Path

target = Path(sys.argv[1])
if not target.exists():
    sys.exit()
text = target.read_text(encoding="utf-8")
for source in sys.argv[2:]:
    block = Path(source).read_text(encoding="utf-8").strip()
    if block in text:
        before, after = text.split(block, 1)
        text = "\n\n".join(p for p in (before.rstrip(), after.strip()) if p)
        text = text + "\n" if text else ""
        target.write_text(text, encoding="utf-8")
        print("✓ reglas eliminadas de CLAUDE.md")
    elif block.splitlines()[0] in text.splitlines():
        print("⚠ La sección de CLAUDE.md fue editada: bórrala a mano")
PY
