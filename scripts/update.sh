#!/bin/bash
# Formula/syake.rb を、syake の Release の版と SHA256 に合わせる。使い方: scripts/update.sh 0.4.0
set -euo pipefail
version=$1
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "版の形が違う: $version" >&2; exit 1; }
cd "$(dirname "$0")/.."
f=Formula/syake.rb
new=$(sed -E -e "s|/v[0-9.]+/syake-[0-9.]+-|/v$version/syake-$version-|" -e "s|^  version \"[^\"]*\"|  version \"$version\"|" "$f")
for target in aarch64-apple-darwin aarch64-unknown-linux-gnu x86_64-unknown-linux-gnu; do
  name=syake-$version-$target.tar.gz
  sum=$(curl -fsSL "https://github.com/ponkore/syake-editor/releases/download/v$version/$name.sha256" | cut -d' ' -f1)
  [[ $sum =~ ^[0-9a-f]{64}$ ]] || { echo "$name の SHA256 を読めない" >&2; exit 1; }
  new=$(sed -E "s|sha256 \"[0-9a-f]{64}\" # $target\$|sha256 \"$sum\" # $target|" <<<"$new")
done
printf '%s\n' "$new" >"$f"
