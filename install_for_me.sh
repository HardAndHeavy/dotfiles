#!/bin/bash
set -e

sudo apt install -y \
  keepass2 \
  htop \
  vlc \
  krita
sudo snap install ardour-snap
sudo snap install blender --classic
sudo snap install telegram-desktop

sudo mkdir -p /usr/share/keyrings
sudo mkdir -p /etc/apt/keyrings

# ===== Yandex Browser =====
sudo rm -f /etc/apt/sources.list.d/yandex-browser.sources
sudo rm -f /usr/share/keyrings/yandex-browser.gpg
curl -fsSL https://repo.yandex.ru/yandex-browser/YANDEX-BROWSER-KEY.GPG | \
  sudo gpg --dearmor --yes -o /usr/share/keyrings/yandex-browser.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/yandex-browser.gpg] https://repo.yandex.ru/yandex-browser/deb/ stable main" | \
  sudo tee /etc/apt/sources.list.d/yandex-browser.list > /dev/null

# ===== Yandex Disk =====
sudo rm -f /etc/apt/sources.list.d/yandex-disk.sources
sudo rm -f /usr/share/keyrings/yandex-disk.gpg
curl -fsSL https://repo.yandex.ru/yandex-disk/YANDEX-DISK-KEY.GPG | \
  sudo gpg --dearmor --yes -o /usr/share/keyrings/yandex-disk.gpg
echo "deb [signed-by=/usr/share/keyrings/yandex-disk.gpg] http://repo.yandex.ru/yandex-disk/deb/ stable main" | \
  sudo tee /etc/apt/sources.list.d/yandex-disk.list > /dev/null

# ===== Max =====
sudo rm -f /etc/apt/sources.list.d/max.sources
sudo rm -f /etc/apt/keyrings/max.gpg
curl -fsSL https://download.max.ru/linux/deb/public.asc | \
  sudo gpg --dearmor --yes -o /etc/apt/keyrings/max.gpg
echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/max.gpg] https://download.max.ru/linux/deb stable main" | \
  sudo tee /etc/apt/sources.list.d/max.list > /dev/null

# ===== OBS Studio (official PPA) =====
sudo add-apt-repository -y ppa:obsproject/obs-studio

# ===== Обновление и установка =====
sudo apt update
sudo apt install -y \
  yandex-browser-stable \
  yandex-disk \
  max \
  obs-studio
