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

version_pattern='^v[0-9]+[.][0-9]+[.][0-9]+$'
tags=$(git tag --points-at "$GITHUB_SHA" --sort=-version:refname |
  awk -v pattern="$version_pattern" '$0 ~ pattern')

if [[ -n "$tags" ]]; then
  releases=$(gh api --paginate "repos/$GH_REPO/releases" --jq '.[].tag_name')
  if grep -Fxq -f <(printf '%s\n' "$tags") <<< "$releases"; then
    echo 'This commit already has a release; skipping.'
    exit 0
  fi
  tag=$(head -n 1 <<< "$tags")
  pnpm release --no-increment --git.tagMatch="$tag" --no-git.tag --no-git.push
  exit 0
fi

latest=$(git tag --list --sort=-version:refname |
  awk -v pattern="$version_pattern" '$0 ~ pattern && !found { print; found = 1 }')
if [[ -z "$latest" ]]; then
  pnpm release 0.1.0 --git.tagMatch=v0.1.0
else
  pnpm release patch --git.tagMatch="$latest"
fi
