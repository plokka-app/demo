#!/usr/bin/env bash
# Builds the plokka site into dist/ from the two submodules:
#
#   /        the plokka landing page (plokka-web, built with plokka's web export)
#   /demo/   the plokka editor demo (plokka's demo build)
#   /sw.js   the demo's service worker, at the root so that it answers /api/ and /__plokka/
#
# The submodules are not changed. Run from the repository root after
# `git submodule update --init`.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
plokka="$root/plokka"
web="$root/plokka-web"

rm -rf "$out"
mkdir -p "$out"

# Dependencies for both builds: plokka-web's build runs plokka's export command.
(cd "$plokka" && npm ci --no-audit --no-fund)

# Landing page at the site root.
(cd "$web" && PLOKKA_DIR="$plokka" bash scripts/build.sh)
cp -R "$web/dist/." "$out/"

# Editor demo under /demo/. The first build writes the editor with base /demo/; the
# second writes the service worker (sw.js) to the site root and the example decks and
# reveal.js under /demo/demo/, the URLs the service worker loads them from.
(cd "$plokka" && npx vite build --mode demo --base /demo/ --outDir "$out/demo" --emptyOutDir)
(cd "$plokka" && npx vite build -c vite.demo.config.ts --outDir "$out")

echo "Built $out: landing page at /, editor demo at /demo/"
