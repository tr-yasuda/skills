#!/usr/bin/env bash
set -euo pipefail

before="$BEFORE_SHA"
if [[ "$before" == 0000000000000000000000000000000000000000 ]]; then
  before=$(git hash-object -t tree /dev/null)
fi

if git diff --quiet "$before" "$GITHUB_SHA" -- skills/; then
  echo 'No skill changes; skipping release.'
  exit 0
else
  status=$?
  if [[ "$status" != 1 ]]; then
    exit "$status"
  fi
fi

version_pattern='^v[0-9]+\.[0-9]+\.[0-9]+$'
tag=$(git tag --points-at "$GITHUB_SHA" --sort=-version:refname |
  awk -v pattern="$version_pattern" '$0 ~ pattern && !found { print; found = 1 }')

if [[ -z "$tag" ]]; then
  latest=$(git tag --list --sort=-version:refname |
    awk -v pattern="$version_pattern" '$0 ~ pattern && !found { print; found = 1 }')
  if [[ -z "$latest" ]]; then
    tag=v0.1.0
  else
    IFS=. read -r major minor patch <<< "${latest#v}"
    tag="v$major.$minor.$((10#$patch + 1))"
  fi
fi

releases=$(gh api --paginate "repos/$GH_REPO/releases" --jq '.[].tag_name')
if grep -Fxq -- "$tag" <<< "$releases"; then
  echo "Release $tag already exists; skipping."
  exit 0
fi

gh release create "$tag" \
  --target "$GITHUB_SHA" \
  --title "$tag" \
  --generate-notes
