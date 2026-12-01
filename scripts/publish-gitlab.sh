#!/bin/sh
set -eu

api() {
  glab api --hostname "$CI_SERVER_FQDN" "$@"
}

project="projects/$CI_PROJECT_ID"
tag=$(jq -nr --arg tag "$CI_COMMIT_TAG" '$tag | @uri')
links_path="$project/releases/$tag/assets/links"
package_path="$project/packages/generic/typify-pdfs/$tag"

glab release create "$CI_COMMIT_TAG" --repo "$CI_PROJECT_URL" \
  --ref "$CI_COMMIT_SHA" --name "$CI_PROJECT_TITLE $CI_COMMIT_TAG" \
  --notes "PDFs built by the pipeline for tag $CI_COMMIT_TAG."

links=$(api --paginate --output ndjson "$links_path")
linked_names=$(printf '%s\n' "$links" | jq -r '.name')
packages=$(api --paginate --output ndjson --method GET "$project/packages" \
  -f package_type=generic -f package_name=typify-pdfs -f package_version="$CI_COMMIT_TAG")
package_id=$(printf '%s\n' "$packages" | jq -sr 'map(select(.name == "typify-pdfs")) | first | .id // empty')
stored_names=''
if [ -n "$package_id" ]; then
  files=$(api --paginate --output ndjson "$project/packages/$package_id/package_files")
  stored_names=$(printf '%s\n' "$files" | jq -r '.file_name')
fi

# Reuse PDFs and links from earlier attempts for the same tag.
for pdf in output/*.pdf; do
  test -s "$pdf"
  name=${pdf##*/}
  asset_path="$package_path/$name"
  if ! printf '%s\n' "$stored_names" | grep -Fxq "$name"; then
    api --method PUT --header 'Content-Type: application/octet-stream' \
      --input "$pdf" "$asset_path" >/dev/null
  fi
  if ! printf '%s\n' "$linked_names" | grep -Fxq "$name"; then
    api --method POST "$links_path" -f name="$name" -f url="$CI_API_V4_URL/$asset_path" \
      -f direct_asset_path="/$name" -f link_type=package >/dev/null
  fi
done
