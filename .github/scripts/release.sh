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

if [[ -n "$tag" ]]; then
  releases=$(gh api --paginate "repos/$GH_REPO/releases" --jq '.[].tag_name')
  if grep -Fxq -- "$tag" <<< "$releases"; then
    echo "Release $tag already exists; skipping."
    exit 0
  fi
  pnpm release --no-increment --git.tagMatch="$tag" --no-git.tag --no-git.push
  exit 0
fi

latest=$(git tag --list --sort=-version:refname |
  awk -v pattern="$version_pattern" '$0 ~ pattern && !found { print; found = 1 }')
if [[ -z "$latest" ]]; then
  pnpm release 0.1.0
else
  pnpm release patch --git.tagMatch="$latest"
fi
