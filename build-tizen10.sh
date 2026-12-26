#!/bin/sh
# Builds release/TizenTube-Tizen10.wgt (unsigned: Apps2Samsung signs it for your TV when it installs it).
set -e
cd "$(dirname "$0")"
[ -d mods/node_modules ] || (cd mods && npm ci)
[ -d standalone/service/node_modules ] || (cd standalone/service && npm install)
[ -d service/node_modules ] || (cd service && npm ci)
(cd mods && npm run build)
(cd service && npx rollup -c rollup.config.js)
(cd standalone/service && npm run build)
mkdir -p standalone/starter/service/dist release
cp standalone/service/dist/index.js standalone/starter/service/dist/index.js
cp standalone/icon.png standalone/starter/icon.png
rm -f release/TizenTube-Tizen10.wgt
(cd standalone/starter && zip -qr ../../release/TizenTube-Tizen10.wgt config.xml index.html icon.png service/dist/index.js)
ls -la release/TizenTube-Tizen10.wgt
