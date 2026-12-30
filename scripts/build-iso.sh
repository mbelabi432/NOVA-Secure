#!/usr/bin/env bash
set -Eeuo pipefail

# Run from the repository root on Debian 13 amd64.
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
if [[ ! -f "$ROOT/config/package-lists/nova-secure.list.chroot" ]]; then
  echo "ERROR: run this script from the NOVA-Secure repository root." >&2; exit 1
fi
chmod 0755 "$ROOT"/config/hooks/live/*.hook.chroot
chmod 0755 "$ROOT"/config/includes.chroot/usr/local/bin/nova-*
sudo lb clean --purge || true
sudo lb config \
  --mode debian \
  --distribution trixie \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free-firmware" \
  --debian-installer live \
  --bootappend-live "boot=live components username=nova hostname=nova-secure locales=es_ES.UTF-8"
sudo lb build
echo "Build finished. Check the generated ISO and test it before distribution."
