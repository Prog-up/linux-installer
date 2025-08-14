#!/bin/bash

set -e

# Check if running as root
if [[ "$EUID" -ne 0 ]]; then
  echo "❌ Please run this script as root (e.g. with sudo)"
  exit 1
fi

echo "🎮 Starting Steam installation for Debian..."

# 1. Ensure "contrib non-free" are enabled in sources.list
SOURCE_LINE="deb http://deb.debian.org/debian/ bookworm main contrib non-free"
if ! grep -q "^$SOURCE_LINE" /etc/apt/sources.list; then
  echo "📄 Updating /etc/apt/sources.list to include contrib and non-free..."
  sed -i '/^deb http:\/\/deb.debian.org\/debian\/ bookworm/ s/main.*/main contrib non-free/' /etc/apt/sources.list

  # If the line doesn't exist at all, append it
  if ! grep -q "^deb http://deb.debian.org/debian/ bookworm" /etc/apt/sources.list; then
    echo "$SOURCE_LINE" >> /etc/apt/sources.list
  fi
else
  echo "✅ contrib/non-free already present in sources.list."
fi

# 2. Enable Multi-Arch for i386
echo "🔀 Enabling i386 architecture..."
dpkg --add-architecture i386

# 3. Update APT package list
echo "🔄 Updating package lists..."
apt update

# 4. Install Steam installer
echo "📦 Installing steam-installer..."
apt install -y steam-installer

# 5. Install additional 32-bit and Vulkan libraries
echo "🧩 Installing additional Vulkan and 32-bit libraries..."
apt install -y \
  mesa-vulkan-drivers \
  libglx-mesa0:i386 \
  mesa-vulkan-drivers:i386 \
  libgl1-mesa-dri:i386

echo "✅ Steam installation complete."
echo "ℹ️  See /usr/share/doc/steam-installer/README.Debian for more information."

