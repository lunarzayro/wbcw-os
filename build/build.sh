#!/bin/bash
# Build ISO WBCW OS. Da eseguire su Ubuntu 24.04 con Internet e sudo.
set -euo pipefail
cd "$(dirname "$0")"
sudo apt-get install -y live-build debootstrap ubuntu-keyring python3-pil squashfs-tools xorriso
python3 ../tools/make-branding.py
sudo lb clean --purge || true
lb config --mode ubuntu --distribution noble \
  --mirror-bootstrap http://archive.ubuntu.com/ubuntu/ \
  --mirror-binary http://archive.ubuntu.com/ubuntu/ \
  --archive-areas "main restricted universe multiverse" \
  --binary-images iso-hybrid --bootloaders "grub-efi,syslinux" \
  --iso-application "WBCW OS" --iso-volume "WBCW_OS" --apt-recommends false
sudo lb build 2>&1 | tee build.log
ls -1 *.iso
