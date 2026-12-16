#!/bin/bash
# Lists, as JSON, the packages of this tap whose GitHub project has a newer release. Every file of
# Casks/ and Formula/ is read: adding a package to the tap is enough, nothing to change here.
# A package must have one url, to a file of a GitHub release, and one sha256.
set -euo pipefail
shopt -s nullglob

packages='[]'
failed=0

error() {
  echo "::error file=$1::$2" >&2
  failed=1
}

latest_tag() {
  local try
  for try in 1 2 3; do
    gh release view --repo "$1" --json tagName --jq .tagName && return
    sleep $((try * 5))
  done
  return 1
}

for file in Casks/*.rb Formula/*.rb; do
  url=$(sed -n 's/^  url "\([^"]*\)".*/\1/p' "$file")
  version=$(sed -n 's/^  version "\([^"]*\)".*/\1/p' "$file")
  url=${url//'#{version}'/$version}
  release='^https://github\.com/([^/]+/[^/]+)/releases/download/([^/]+)/[^/[:space:]]+$'
  if ! [[ $url =~ $release ]] || [ "$(grep -c '^  sha256 "' "$file")" != 1 ]; then
    error "$file" "Cannot follow this package: it needs one url to a GitHub release file and one sha256"
    continue
  fi
  repo=${BASH_REMATCH[1]}
  current=${BASH_REMATCH[2]}

  if ! latest=$(latest_tag "$repo"); then
    error "$file" "Cannot read the latest release of $repo"
    continue
  fi
  echo "$file: $current, latest $latest" >&2
  [ "$latest" != "$current" ] || continue

  # a Mac is only needed for the casks and the formulas that require macOS
  kind=formula os=ubuntu-latest
  case $file in Casks/*) kind=cask os=macos-latest ;; esac
  if grep -q '^  depends_on :\{0,1\}macos' "$file"; then os=macos-latest; fi

  packages=$(jq -c --arg name "$(basename "$file" .rb)" --arg file "$file" --arg kind "$kind" \
    --arg os "$os" --arg from "$current" --arg to "$latest" \
    '. + [{$name, $file, $kind, $os, $from, $to}]' <<<"$packages")
done

# the packages found are listed even when another one failed
echo "$packages"
exit $failed
