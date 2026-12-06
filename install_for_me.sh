#!/bin/bash
set -euo pipefail

if (( $# > 0 )); then
  echo "Usage: $0" >&2
  exit 2
fi

for command in curl gpg gpgv; do
  if ! command -v "$command" > /dev/null; then
    echo "Missing $command. Install prerequisites: sudo apt install curl gnupg gpgv ca-certificates" >&2
    exit 1
  fi
done

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT
mkdir -m 700 "$workdir/gnupg"

refresh_repository() {
  local name=$1 key_url=$2 repo_url=$3 keyring=$4 options=$5
  echo "Refreshing repository key: $name"
  curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
    --connect-timeout 15 --max-time 120 "$key_url" -o "$workdir/$name.asc"
  gpg --batch --yes --dearmor -o "$workdir/$name.gpg" "$workdir/$name.asc"
  curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
    --connect-timeout 15 --max-time 120 "$repo_url/dists/stable/InRelease" -o "$workdir/$name.InRelease"
  # Do not replace a working key/source if the published key cannot verify the repository.
  gpgv --homedir "$workdir/gnupg" --keyring "$workdir/$name.gpg" "$workdir/$name.InRelease"
  sudo install -D -m 0644 "$workdir/$name.gpg" "$keyring"
  if [[ "$name" == yandex-browser ]]; then
    # The browser's postinst and daily cron job recreate this deb822 file.
    # Use the same format/path instead of fighting them with a legacy .list.
    cat > "$workdir/$name.sources" <<EOF
Types: deb
URIs: $repo_url/
Suites: stable
Components: main
Architectures: amd64
Signed-By: $keyring
EOF
  else
    printf 'deb [%s] %s stable main\n' "$options" "$repo_url" > "$workdir/$name.list"
  fi
  install_repository_source "$name"
}

install_repository_source() {
  local name=$1
  if [[ "$name" == yandex-browser ]]; then
    sudo install -m 0644 "$workdir/$name.sources" "/etc/apt/sources.list.d/$name.sources"
    sudo rm -f "/etc/apt/sources.list.d/$name.list"
  else
    sudo install -m 0644 "$workdir/$name.list" "/etc/apt/sources.list.d/$name.list"
    # Replace an alternative deb822 entry only after successful verification.
    sudo rm -f "/etc/apt/sources.list.d/$name.sources"
  fi
}

# Keys may rotate or have their expiry extended: always fetch the current official copies.
refresh_repository yandex-browser \
  https://repo.yandex.ru/yandex-browser/YANDEX-BROWSER-KEY.GPG \
  https://repo.yandex.ru/yandex-browser/deb \
  /usr/share/keyrings/yandex-browser.gpg \
  'arch=amd64 signed-by=/usr/share/keyrings/yandex-browser.gpg'

refresh_repository yandex-disk \
  https://repo.yandex.ru/yandex-disk/YANDEX-DISK-KEY.GPG \
  https://repo.yandex.ru/yandex-disk/deb \
  /usr/share/keyrings/yandex-disk.gpg \
  'signed-by=/usr/share/keyrings/yandex-disk.gpg'

refresh_repository max \
  https://download.max.ru/linux/deb/public.asc \
  https://download.max.ru/linux/deb \
  /etc/apt/keyrings/max.gpg \
  'arch=amd64 signed-by=/etc/apt/keyrings/max.gpg'

# Treat partial index download failures as errors, not a successful update.
sudo apt-get update --error-on=any
sudo apt install -y \
  software-properties-common \
  keepass2 \
  htop \
  vlc \
  krita
sudo snap install ardour-snap
sudo snap install blender --classic
sudo snap install telegram-desktop

# ===== OBS Studio (official PPA) =====
sudo add-apt-repository -y ppa:obsproject/obs-studio

# ===== Обновление и установка =====
sudo apt-get update --error-on=any
sudo apt install -y \
  yandex-browser-stable \
  yandex-disk \
  max \
  obs-studio

# Package post-install scripts may append their own repository entries.
# Restore the verified sources to avoid duplicates and preserve signed-by.
for repository in yandex-browser yandex-disk max; do
  install_repository_source "$repository"
done

# ===== Goose CLI (stable, without interactive configuration) =====
echo "Installing Goose CLI"
curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
  --connect-timeout 15 --max-time 120 \
  https://github.com/aaif-goose/goose/releases/download/stable/download_cli.sh \
  -o "$workdir/download_cli.sh"
CONFIGURE=false bash "$workdir/download_cli.sh"
