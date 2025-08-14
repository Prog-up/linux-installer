#!/bin/bash

set -e

echo "🔧 Updating APT packages..."
sudo apt update
sudo apt install -y flatpak gnome-software-plugin-flatpak curl gnupg apt-transport-https software-properties-common

# --------------------------
# 1. Install Brave via APT
# --------------------------
echo "🦁 Installing Brave Browser..."

if ! command -v brave-browser &> /dev/null; then
  curl -fsS https://dl.brave.com/install.sh | sh
else
  echo "Brave is already installed."
fi

# --------------------------
# 2. Install Steam via APT
# --------------------------
echo "🎮 Installing Steam..."
sudo bash steam.sh

# --------------------------
# 3. Enable Flathub
# --------------------------
if ! flatpak remote-list | grep -q flathub; then
  echo "🌐 Adding Flathub remote..."
  sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
fi

# --------------------------
# 4. Install Flatpak apps
# --------------------------
flatpak_apps=(
  io.bassi.Amberol         # amberol
  com.github.rafostar.Clapper              # clapper
  org.gnome.Loupe                          # image-viewer
  com.obsproject.Studio                    # obs-studio
  org.gnome.Papers                         # papers
  org.nickvision.tubeconverter             # parabolic
  com.stremio.Stremio			   # stremio
  io.github.seadve.Mousai	           # mousail
  com.mattjakeman.ExtensionManager         # extension-manager
  com.github.tchx84.Flatseal               # flatseal
  io.missioncenter.MissionCenter           # mission-center
  com.usebottles.bottles                   # bottles
  com.discordapp.Discord                   # discord
  com.heroicgameslauncher.hgl              # heroic
  io.github.rustdesk.RustDesk              # rustdesk
  org.gnome.Snapshot                       # gnome-camera
)

echo "📦 Installing Flatpak apps..."
for app in "${flatpak_apps[@]}"; do
  echo "Installing $app..."
  sudo flatpak install -y flathub "$app"
done

echo "✅ All selected apps have been installed."

