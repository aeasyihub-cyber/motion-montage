#!/usr/bin/env bash
# motion-montage · build_three.sh — bundle three.js + post-processing into ONE classic script
# for a 3D-world composition (file:// pages can't load ES modules, so we ship an IIFE).
#
#   bash build_three.sh <project-dir>        → <project-dir>/lib/three-bundle.js
#
# Exposes window.THREE and window.TX3 = { EffectComposer, RenderPass, UnrealBloomPass, BokehPass,
# OutputPass, ShaderPass, RoomEnvironment, RoundedBoxGeometry, mergeGeometries }.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIR="${1:?usage: build_three.sh <project-dir>}"
cd "$HERE"
[[ -d node_modules/three ]] || npm i --no-audit --no-fund --silent --no-save three@0.170.0 esbuild
mkdir -p "$DIR/lib"
npx esbuild entry.js --bundle --format=iife --minify --outfile="$DIR/lib/three-bundle.js" --log-level=warning
echo "✓ $DIR/lib/three-bundle.js  (load it after the engine libs: <script src=\"lib/three-bundle.js\"></script>)"
