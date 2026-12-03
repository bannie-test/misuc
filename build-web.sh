#!/usr/bin/env bash
# Builds the web version (installable, works offline) from the same
# assets/index.html the Android app uses.
#   ./build-web.sh [output-dir]      (default: _site)
# GitHub Actions runs this on every push to the `web` branch and deploys the
# result to GitHub Pages (.github/workflows/deploy-pages.yml).
set -euo pipefail
cd "$(dirname "$0")"
OUT=${1:-_site}
rm -rf "$OUT" && mkdir -p "$OUT"
export OUT
python3 - <<'PY'
import os
out = os.environ['OUT']
src = open('assets/index.html', encoding='utf-8').read()
head = open('web/head.html', encoding='utf-8').read()
foot = open('web/foot.html', encoding='utf-8').read()
assert src.count('</head>') == 1 and src.count('</body>') == 1
open(os.path.join(out, 'index.html'), 'w', encoding='utf-8').write(
    src.replace('</head>', head + '</head>').replace('</body>', foot + '</body>'))
PY
VERSION=$(cat "$OUT/index.html" web/manifest.webmanifest web/sw.js | sha1sum | cut -c1-10)
sed "s/__VERSION__/$VERSION/" web/sw.js > "$OUT/sw.js"
cp web/manifest.webmanifest web/icon-192.png web/icon-512.png "$OUT/"
echo "Built $OUT/ (version $VERSION)"
