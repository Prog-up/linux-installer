#!/bin/bash

if [[ -z "$1" ]]; then
  echo "Usage: $0 <username>"
  exit 1
fi

# Add admin priviledges to current user
# sudo bash add_sudo_user.sh "$1"

# Update
sudo apt update -y
sudo apt upgrade -y

# Uninstall defaults apps
packages=(
  aisleriot
  cheese-common
  cheese
  eog
  evince-common
  evince
  evolution
  file-roller
  five-or-more
  four-in-a-row
  gnome-2048
  gnome-chess
  gnome-contacts
  gnome-klotski
  gnome-mahjongg
  gnome-maps
  gnome-mines
  gnome-music
  gnome-nibbles
  gnome-robots
  gnome-system-monitor
  gnome-shell-extension-prefs
  gnome-shell-extensions
  gnome-sudoku
  gnome-taquin
  gnome-tetravex
  gnome-terminal
  gnome-video-effects
  hitori
  iagno
  libcheese-gtk25
  libcheese8
  lightsoff
  quadrapassel
  shotwell-common
  shotwell
  simple-scan
  swell-foop
  synaptic
  tali
  transmission-common
  transmission-gtk
  im-config 
  totem 
  totem-plugins   
  rhythmbox 
  software-properties-gtk 
  yelp 
  software-properties-common
)
sudo apt remove --purge -y "${packages[@]}"
sudo apt autoremove --purge -y


# Basic apps
sudo apt install -y git vim geany gnome-console gnome-software adwaita-icon-theme-full
./install_apps.sh

# Firefox theme
sudo install -d -m 0755 /etc/apt/keyrings
wget -q https://packages.mozilla.org/apt/repo-signing-key.gpg -O- | sudo tee /etc/apt/keyrings/packages.mozilla.org.asc > /dev/null
echo "deb [signed-by=/etc/apt/keyrings/packages.mozilla.org.asc] https://packages.mozilla.org/apt mozilla main" | sudo tee -a /etc/apt/sources.list.d/mozilla.list > /dev/null
echo '
Package: *
Pin: origin packages.mozilla.org
Pin-Priority: 1000
' | sudo tee /etc/apt/preferences.d/mozilla
sudo apt-get update -y && sudo apt remove --purge -y firefox-esr && sudo apt-get install firefox -y
curl -s -o- https://raw.githubusercontent.com/rafaelmardojai/firefox-gnome-theme/master/scripts/install-by-curl.sh | bash
firefox https://github.com/rafaelmardojai/firefox-gnome-theme?tab=readme-ov-file#enabling-optional-features

# GTK3 theme
curl -s https://julianfairfax.codeberg.page/package-repo/pub.gpg | gpg --dearmor | sudo dd of=/usr/share/keyrings/julians-package-repo.gpg
echo 'deb [ signed-by=/usr/share/keyrings/julians-package-repo.gpg ] https://julianfairfax.codeberg.page/package-repo/debs packages main' | sudo tee /etc/apt/sources.list.d/julians-package-repo.list
sudo apt update -y && sudo apt install adw-gtk3 -y
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark' && gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# GIMP
sudo apt install gimp -y
git clone https://github.com/dp0sk/adw-gimp3
cd adw-gimp3
./install.sh
cd ..
rm -rf adw-gimp3
firefox https://github.com/dp0sk/adw-gimp3#adw-gimp3

# Kvantum
sudo apt install qt5-style-kvantum -y
git clone https://github.com/GabePoel/KvLibadwaita.git
cd KvLibadwaita
./install.sh
cd ..
rm -rf KvLibadwaita

# MoreWaita custom
git clone https://github.com/somepaulo/MoreWaita.git
cd MoreWaita 
./install.sh
cd ..
rm -rf MoreWaita /usr/share/icons/MoreWaita/scalable/apps /usr/share/icons/MoreWaita/scalable/legacy /usr/share/icons/MoreWaita/symbolic/ /usr/share/icons/MoreWaita/symbolic/apps /usr/share/icons/MoreWaita/symbolic/legacy /usr/share/icons/MoreWaita/symbolic/status
gsettings set org.gnome.desktop.interface icon-theme 'MoreWaita'

# Plymouth
sudo apt install -y xserver-xorg-video-intel plymouth plymouth-themes
# Add theme

# Extensions
cat extensions.part_aa extensions.part_ab > extensions.tar.gz
tar cvf extensions.tar.gz
cp -r home/enzo/.local/share/gnome-shell/extensions/*  ~/.local/share/gnome-shell/extensions/ -r

echo "-> Tweaks and restart"
