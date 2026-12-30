#!/usr/bin/env bash
set -Eeuo pipefail

# Build NOVA Secure from Debian Live Build. Run on Debian 13 amd64.
if [[ "$(dpkg --print-architecture 2>/dev/null || true)" != "amd64" ]]; then
  echo "ERROR: build on Debian amd64." >&2; exit 1
fi
if [[ $EUID -eq 0 ]]; then
  echo "Run this script as a normal user with sudo access, not as root." >&2; exit 1
fi
for cmd in sudo lb; do
  command -v "$cmd" >/dev/null || { echo "Missing command: $cmd" >&2; exit 1; }
done
ROOT="$(pwd)"
cd "$ROOT"
sudo lb clean --purge || true
lb config \
  --mode debian \
  --distribution trixie \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free-firmware" \
  --debian-installer live \
  --bootappend-live "boot=live components username=nova hostname=nova-secure locales=es_ES.UTF-8"
lb build
echo "Build finished. Check the generated ISO and test it before distribution."
