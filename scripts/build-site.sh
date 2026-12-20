#!/usr/bin/env bash
# Rebuilds the committed site in site/ from plokka-app/plokka and plokka-app/plokka-web:
#
#   /        the plokka landing page (plokka-web, built with plokka's web export)
#   /demo/   the plokka editor demo (plokka's demo build)
#   /sw.js   the demo's service worker, at the root so that it answers /api/ and /__plokka/
#
# Clones both repositories into .build/ (read access required), builds them, replaces
# site/, and records the source commits in SOURCE_COMMITS.
#
#   PLOKKA_REF      branch, tag or commit of plokka-app/plokka (default: main)
#   PLOKKA_WEB_REF  branch, tag or commit of plokka-app/plokka-web (default: main)
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
work="$root/.build"
out="$root/site"
plokka="$work/plokka"
web="$work/plokka-web"

fetch() { # url dir ref
  if [ ! -d "$2/.git" ]; then git clone --quiet "$1" "$2"; fi
  git -C "$2" fetch --quiet origin
  git -C "$2" checkout --quiet --detach "origin/$3" 2>/dev/null || git -C "$2" checkout --quiet --detach "$3"
}

mkdir -p "$work"
fetch https://github.com/plokka-app/plokka.git "$plokka" "${PLOKKA_REF:-main}"
fetch https://github.com/plokka-app/plokka-web.git "$web" "${PLOKKA_WEB_REF:-main}"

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

{
  echo "plokka-app/plokka $(git -C "$plokka" rev-parse HEAD)"
  echo "plokka-app/plokka-web $(git -C "$web" rev-parse HEAD)"
} > "$root/SOURCE_COMMITS"

echo "Built $out from:"
cat "$root/SOURCE_COMMITS"
