#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

expected=$(cat .typst-version)
version=$(typst --version)
version=${version#typst }
version=${version%% *}
if [ "$version" != "$expected" ]; then
  printf 'Typst %s is required. Installed version is %s.\n' "$expected" "$version" >&2
  exit 1
fi

mkdir -p output
for source in main.typ app/demo-default.typ app/demo-heia.typ; do
  name=${source##*/}
  destination="output/${name%.typ}.pdf"
  if [ "$source" = main.typ ]; then
    destination="output/report.pdf"
  fi
  printf '%s → %s\n' "$source" "$destination"
  typst compile --ignore-system-fonts --font-path app/fonts "$source" "$destination"
done
