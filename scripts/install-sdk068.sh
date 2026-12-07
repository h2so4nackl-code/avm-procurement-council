#!/usr/bin/env bash
# Download a pinned official archive as data, verify before using any executable.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cache="$root/.tooling/sdk068"
mkdir -p "$cache"
archive="$cache/avm-sdk-linux-x86_64.tar.gz"
if [[ ! -f "$archive" ]]; then
  curl --fail --location --proto '=https' --tlsv1.2 'https://github.com/gosh-sh/avm-sdk/releases/download/avm-dev-11451d4a83c8-sdk-072352bac1c6/avm-sdk-linux-x86_64.tar.gz' --output "$archive.partial"
  mv -- "$archive.partial" "$archive"
fi
printf '%s  %s\n' '64075ed80d74058a663defe008e5786c05bca86a2d32b19f18cb6a29c0ae8efa' "$archive" | sha256sum --check -
if [[ "${AVM_VERIFY_ARCHIVE_ONLY:-0}" == 1 ]]; then exit 0; fi
if [[ ! -d "$cache/avm-sdk-linux-x86_64" ]]; then tar --no-same-owner -xzf "$archive" -C "$cache"; fi
python3 "$root/scripts/sdk068_check.py" "$cache/avm-sdk-linux-x86_64"
