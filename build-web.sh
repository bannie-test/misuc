#!/usr/bin/env bash
# Builds the web version (installable, works offline) into docs/ from the same
# assets/index.html the Android app uses. Serve docs/ with any static host,
# e.g. GitHub Pages (Settings > Pages > Branch: web, folder: /docs).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p docs
python3 - <<'PY'
src = open('assets/index.html', encoding='utf-8').read()
head = open('web/head.html', encoding='utf-8').read()
foot = open('web/foot.html', encoding='utf-8').read()
assert src.count('</head>') == 1 and src.count('</body>') == 1
open('docs/index.html', 'w', encoding='utf-8').write(
    src.replace('</head>', head + '</head>').replace('</body>', foot + '</body>'))
PY
VERSION=$(cat docs/index.html web/manifest.webmanifest web/sw.js | sha1sum | cut -c1-10)
sed "s/__VERSION__/$VERSION/" web/sw.js > docs/sw.js
cp web/manifest.webmanifest web/icon-192.png web/icon-512.png docs/
touch docs/.nojekyll
echo "Built docs/ (version $VERSION)"
