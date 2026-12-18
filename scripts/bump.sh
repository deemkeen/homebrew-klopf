#!/bin/bash
# Points Formula/klopf.rb at a Klopf release: its version and the checksums from its SHA256SUMS.
#
# Usage: scripts/bump.sh 0.12.0
set -eu
version="${1:?Usage: scripts/bump.sh <version>}"
formula="$(dirname "$0")/../Formula/klopf.rb"
sums="$(curl -fsSL "https://github.com/deemkeen/klopf/releases/download/v${version}/SHA256SUMS")"
sed -i.bak "s/^  version \".*\"/  version \"${version}\"/" "${formula}"
for target in aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-musl x86_64-unknown-linux-musl
do
  sum="$(printf '%s\n' "${sums}" | awk -v f="klopf-v${version}-${target}.tar.gz" '$2 == f { print $1 }')"
  if [[ -z "${sum}" ]]
  then
    echo "SHA256SUMS of ${version} has no ${target}." >&2
    exit 1
  fi
  # The sha256 line follows the url line of its target.
  awk -v t="${target}" -v s="${sum}" '
    index($0, t ".tar.gz") { print; getline; sub(/"[0-9a-f]*"/, "\"" s "\""); print; next } { print }
  ' "${formula}" >"${formula}.new"
  mv "${formula}.new" "${formula}"
done
rm -f "${formula}.bak"
echo "Formula/klopf.rb now installs Klopf ${version}."
