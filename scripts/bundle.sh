#!/usr/bin/env bash
# Run from the workspace root after npm run build.
set -euo pipefail
out="${1:?Provide a fresh output directory}"
mkdir "$out"
mkdir -p "$out"/packages/{ina-monitor-app,ina-monitor-core} "$out/assets"
cp LICENSE README.md package.json package-lock.json "$out/"
cp assets/screenshot.JPG "$out/assets/"
app=packages/ina-monitor-app
core=packages/ina-monitor-core
cp "$app/package.json" "$app/check-renderer.mjs" "$out/$app/"
cp -R "$app/dist-electron" "$app/dist-renderer" "$out/$app/"
cp "$core/package.json" "$out/$core/"
cp -R "$core/dist" "$out/$core/"
node "$out/$app/check-renderer.mjs"
test -s "$out/$app/dist-electron/main.js"
test -s "$out/$app/dist-electron/preload.js"
test -s "$out/$core/dist/index.js"
