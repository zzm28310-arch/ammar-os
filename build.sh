#!/bin/bash

set -e

echo "🔥 Ammar OS Builder Starting..."

# تثبيت الأدوات
sudo apt update
sudo apt install -y live-build git curl

# مجلد المشروع
mkdir -p ammar-os
cd ammar-os

# تنظيف
lb clean

# إعداد النظام
lb config \
--distribution bookworm \
--archive-areas "main contrib non-free non-free-firmware" \
--binary-images iso-hybrid \
--debian-installer live \
--bootappend-live "boot=live components quiet splash username=ammar hostname=ammar-os"

# باكدجات قوية (XFCE + شكل فخم)
mkdir -p config/package-lists

cat <<EOF > config/package-lists/desktop.list.chroot
task-xfce-desktop
lightdm
lightdm-gtk-greeter
network-manager
neofetch
htop
git
curl
wget
vim
arc-theme
papirus-icon-theme
fonts-firacode
plymouth
plymouth-themes
EOF

# Branding
mkdir -p config/includes.chroot/etc

echo "ammar-os" > config/includes.chroot/etc/hostname

# neofetch auto
mkdir -p config/includes.chroot/etc/skel
echo "neofetch" >> config/includes.chroot/etc/skel/.bashrc

# LightDM theme (dark)
mkdir -p config/includes.chroot/etc/lightdm
cat <<EOF > config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf
[greeter]
theme-name=Arc-Dark
icon-theme-name=Papirus
font-name=Sans 10
background=#0a0a0a
EOF

# Build ISO
echo "⚡ Building ISO..."
sudo lb build

echo "✅ DONE! ISO جاهز 🔥"
