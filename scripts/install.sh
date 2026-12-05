#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
THEME_DIR="$REPO_ROOT/theme"
PATCH_ROOT="${HOME}/.gemini/antigravity/theme-patch"
TARGET_DIR="${PATCH_ROOT}/user"
STAMP="$(date +%Y%m%d-%H%M%S)"

if [ ! -d "$PATCH_ROOT" ]; then
  echo "[WARN] Antigravity theme-patch directory not found at: $PATCH_ROOT"
  echo "       Please install chuanban-antigravity-theme-patch first, then re-run this script."
fi

mkdir -p "$TARGET_DIR"

for f in custom.css custom.js config.json; do
  if [ -f "$TARGET_DIR/$f" ]; then
    cp "$TARGET_DIR/$f" "$TARGET_DIR/${f}.bak-${STAMP}"
  fi
done

cp "$THEME_DIR/custom.css" "$TARGET_DIR/custom.css"
cp "$THEME_DIR/custom.js"  "$TARGET_DIR/custom.js"

if command -v python3 >/dev/null 2>&1; then
  python3 - "$THEME_DIR/config.eva00.json" "$TARGET_DIR/config.json" <<'PY'
import json, os, sys
eva_path, user_path = sys.argv[1], sys.argv[2]
with open(eva_path, 'r', encoding='utf-8') as f:
    eva = json.load(f)
user = {}
if os.path.exists(user_path):
    with open(user_path, 'r', encoding='utf-8') as f:
        user = json.load(f)
user['darkPreset'] = eva['darkPreset']
user.setdefault('modules', {})
user['modules']['customCss'] = True
user['modules']['customJs'] = True
user.setdefault('darkThemeVars', {})
user['darkThemeVars'].update(eva['darkThemeVars'])
with open(user_path, 'w', encoding='utf-8') as f:
    json.dump(user, f, indent=2, ensure_ascii=False)
    f.write('\n')
PY
else
  cp "$THEME_DIR/config.eva00.json" "$TARGET_DIR/config.json"
fi

echo ""
echo "[OK] EVA-00 // Rei Ayanami theme installed to: $TARGET_DIR"
echo "     Switch wallpapers or adjust opacity under: Settings -> Appearance -> EVA-00."
