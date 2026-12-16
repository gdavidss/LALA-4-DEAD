#!/bin/sh
# Builds the browser version into $OUT (default: /tmp/lala4dead-web). Needs uv (https://docs.astral.sh/uv/).
# pygbag packs the whole folder it is given, so it gets a clean copy without the old PyInstaller build/ and dist/.
set -e
cd "$(dirname "$0")"
OUT="${OUT:-/tmp/lala4dead-web}"
SRC="$(mktemp -d)/lala4dead"
mkdir -p "$SRC"
cp -R main.py 8BitMadness.ttf img sounds "$SRC/"
uvx pygbag --build --ume_block 0 --title "LALA 4 DEAD" --template "$PWD/web.tmpl" "$SRC" >/dev/null
mkdir -p "$OUT"
cp "$SRC"/build/web/* "$OUT/"
cp img/player.png "$OUT/favicon.png"
cp img/menu_bg.png "$OUT/loading.png"
touch "$OUT/.nojekyll"
echo "built $OUT"
