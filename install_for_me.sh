#!/bin/bash
sudo apt install -y \
  keepass2 \
  htop \
  vlc \
  ardour \
  krita
sudo snap install blender --classic
sudo snap install telegram-desktop

sudo mkdir -p /usr/share/keyrings
sudo mkdir -p /etc/apt/keyrings

# ===== Yandex Browser =====
sudo rm -f /etc/apt/sources.list.d/yandex-browser.sources
sudo rm -f /usr/share/keyrings/yandex-browser.gpg
printf '%s\n' \
  'Types: deb' \
  'URIs: https://repo.yandex.ru/yandex-browser/deb/' \
  'Suites: stable' \
  'Components: main' \
  'Signed-By: /usr/share/keyrings/yandex-browser.gpg' | \
  sudo tee /etc/apt/sources.list.d/yandex-browser.sources > /dev/null
curl -fsSL https://repo.yandex.ru/yandex-browser/YANDEX-BROWSER-KEY.GPG | \
  sudo gpg --dearmor --yes -o /usr/share/keyrings/yandex-browser.gpg

# ===== Yandex Disk =====
sudo rm -f /etc/apt/sources.list.d/yandex-disk.sources
sudo rm -f /usr/share/keyrings/yandex-disk.gpg
printf '%s\n' \
  'Types: deb' \
  'URIs: http://repo.yandex.ru/yandex-disk/deb/' \
  'Suites: stable' \
  'Components: main' \
  'Signed-By: /usr/share/keyrings/yandex-disk.gpg' | \
  sudo tee /etc/apt/sources.list.d/yandex-disk.sources > /dev/null
curl -fsSL https://repo.yandex.ru/yandex-disk/YANDEX-DISK-KEY.GPG | \
  sudo gpg --dearmor --yes -o /usr/share/keyrings/yandex-disk.gpg

# ===== Max =====
sudo rm -f /etc/apt/sources.list.d/max.sources
sudo rm -f /etc/apt/keyrings/max.gpg
printf '%s\n' \
  'Types: deb' \
  'URIs: https://download.max.ru/linux/deb' \
  'Suites: stable' \
  'Components: main' \
  'Architectures: amd64' \
  'Signed-By: /etc/apt/keyrings/max.gpg' | \
  sudo tee /etc/apt/sources.list.d/max.sources > /dev/null
curl -fsSL https://download.max.ru/linux/deb/public.asc | \
  sudo gpg --dearmor -o /etc/apt/keyrings/max.gpg

# ===== Обновление и установка =====
sudo apt update
sudo apt install -y \
  yandex-browser-stable \
  yandex-disk \
  max
