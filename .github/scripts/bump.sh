#!/bin/bash
# bump.sh FILE FROM TO: moves a cask or a formula from one release tag to another, checksum included.
set -euo pipefail

file=$1
export FROM=${2#v} TO=${3#v}

perl -pi -e 's/\Q$ENV{FROM}\E/$ENV{TO}/g if /^  (url|version) "/' "$file"

url=$(sed -n 's/^  url "\([^"]*\)".*/\1/p' "$file")
url=${url//'#{version}'/$TO}
download=$(mktemp)
trap 'rm -f "$download"' EXIT
curl -fsSL --retry 3 -o "$download" "$url"
SHA=$(shasum -a 256 "$download" | cut -d' ' -f1)
export SHA
perl -pi -e 's/^  sha256 "[^"]*"/  sha256 "$ENV{SHA}"/' "$file"

git diff
