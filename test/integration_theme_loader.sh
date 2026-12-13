#!/usr/bin/env bash
# Exercise both themes using the same bundle as deployment.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
out="$work/site"
printf 'cache_dir: gems/themes/.jekyll-cache/integration\ndisable_disk_cache: true\nimagemagick:\n  enabled: false\n' > "$work/fast.yml"

build_theme() {
  echo "Building $1"
  printf 'theme: %s\n' "$1" > "$work/theme.yml"
  bundle exec jekyll build --quiet --config "_config.yml,$work/fast.yml,$work/theme.yml" --destination "$out"
  grep -q 'id="profile-img-main"' "$out/index.html"
  grep -q 'wang2027exoroute' "$out/publications/index.html"
  test -s "$out/assets/img/publication_preview/exoroute.webp"
  test -s "$out/assets/js/theme.js"
  test -s "$out/assets/css/tailwind.css"
  test -s "$out/cv/index.html"
}

build_theme al_folio_core
cp "$out/assets/css/main.css" "$work/original.css"
cp "$out/assets/js/theme.js" "$work/original.js"
build_theme al_folio_theme_neubrutalism
grep -q -- '--neo-paper' "$out/assets/css/main.css"
grep -q 'class="paper-search"' "$out/publications/index.html"
test -s "$out/assets/img/neo-star.svg"
cmp "$out/assets/js/theme.js" "$work/original.js"
build_theme al_folio_core
cmp "$out/assets/css/main.css" "$work/original.css"
test ! -e "$out/assets/img/neo-star.svg"
if grep -q 'class="paper-search"' "$out/publications/index.html"; then
  echo "Child theme markup leaked into core" >&2
  exit 1
fi
echo "Passed theme switching and restoration of core"
