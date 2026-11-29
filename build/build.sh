#!/bin/bash
# Build ISO WBCW OS (live-build 3.x di Ubuntu 24.04)
set -euo pipefail
cd "$(dirname "$0")"
sudo apt-get install -y live-build debootstrap ubuntu-keyring python3-pil squashfs-tools xorriso wget gnupg
python3 ../tools/make-branding.py
sudo lb clean --purge || true

# Chrome si installa dall'hook (la chiave va messa prima del repository)
rm -f config/archives/google-chrome.list.chroot
rm -rf config/hooks
mkdir -p config/hooks
cat > config/hooks/0100-wbcw.chroot <<'HOOK'
#!/bin/sh
set -e
apt-get update
apt-get install -y wget gnupg ca-certificates
wget -qO- https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor > /etc/apt/trusted.gpg.d/google-chrome.gpg
echo 'deb [arch=amd64] https://dl.google.com/linux/chrome/deb/ stable main' > /etc/apt/sources.list.d/google-chrome.list
apt-get update
apt-get install -y google-chrome-stable
update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/wbcw/wbcw.plymouth 200
update-alternatives --set default.plymouth /usr/share/plymouth/themes/wbcw/wbcw.plymouth
sed -i '/^GRUB_THEME=/d;/^GRUB_DISTRIBUTOR=/d' /etc/default/grub
printf 'GRUB_THEME=/usr/share/grub/themes/wbcw/theme.txt\nGRUB_DISTRIBUTOR="WBCW OS"\nGRUB_CMDLINE_LINUX_DEFAULT="quiet splash"\n' >> /etc/default/grub
ufw --force enable || true
systemctl enable apparmor unattended-upgrades || true
update-initramfs -u
HOOK
chmod +x config/hooks/0100-wbcw.chroot

lb config --mode ubuntu --distribution noble \
  --mirror-bootstrap http://archive.ubuntu.com/ubuntu/ \
  --mirror-binary http://archive.ubuntu.com/ubuntu/ \
  --archive-areas "main restricted universe multiverse" \
  --binary-images iso-hybrid \
  --iso-application "WBCW OS" --iso-volume "WBCW_OS" \
  --apt-recommends false
sudo lb build 2>&1 | tee build.log
ls -1 *.iso
