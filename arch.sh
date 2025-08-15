#/bin/bash


# Yay
sudo pacman -S --needed git base-devel && git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si

# enable multilib and custom pacman
sudo vi /etc/pacman.conf
# neovim
# ghostty
# brave
# gimp
# kvantum
# plymouth
# steam
# flatpak
# amberol
# clapper
# loupe
# obs
# papers
# parabolic
# stremio
# mousail
# extension manager
# flatseal
# mission-center
# bottles
# discord
# heroic
# rustdesk
# snapshot
# apostrophe
# calculator
# clocks
# blender
# embellish
# upscayl
# fragments
# sound recorder 
# libreoffice
# alpaca
# datagrip
# android studio
# codium
# fracal
# caprine
# protonplus
# save desktop
# tweaks
# impression
# virtual machine manager
# thunderbird
# rnote
# nix
# firefox dev edition
sudo yay

# install nvidia drivers

yay -Sy neovim ghostty brave-bin gimp gtk3 gnome-themes-extra adwaita-qt kvantum-qt5 plymouth steam flatpak obs-studio parabolic stremio extension-manager flatseal discord heroic-games-launcher-bin rustdesk-bin blender cuda upscayl-bin libreoffice-fresh otf-montserrat hunspell-fr alpaca-ia ollama-cuda qemu-base datagrip android-studio qt5-wayland qt6-wayland vscodium-bin caprine protonplus savedesktop gnome-tweaks libvirt dnsmasq openbsd-netcat virt-manager thunderbird curl wget firefox-developer-edition nvidia nvidia-utils nvidia-smi firefox-gnome-theme nvidia-settings cuda lib32-nvidia-utils opencl-nvidia linux-firmware linux-firmware-qlogic aic94xx-firmware wd719x-firmware mesa vulkan-intel lib32-mesa lib32-vulkan-intel lib32-nvidia-utils egl-wayland power-profiles-daemon nvidia-prime noto-fonts ttf-dejavu ttf-ibm-plex ttf-liberation

sudo flatpak install -y flathub io.bassi.Amberol com.github.rafostar.Clapper org.gnome.Loupe io.github.seadve.Mousail org.gnome.gitlab.somas.Apostrophe io.github.getnf.embellish de.haeckerfelix.Fragments org.gnome.SoundRecorder org.gnome.Fractal io.gitlab.adhami3310.Impression com.github.flxzt.rnote io.missioncenter.MissionCenter com.usebottles.bottles
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon

# firefox adwaita
# morewaita
# gtk3 theme
# gimp theme
# kvantum adwaita
# plymouth
# gnome extensions
# gnome software support for flatpak
# neovim
# gostty
# thunderbird theme
# https://wiki.archlinux.org/title/LibreOffice#Grammar_checking_with_LanguageTool
# https://aur.archlinux.org/cgit/aur.git/tree/INSTALL.md?h=firefox-gnome-theme
# install proxima nova rg or change to montserrat
echo "QT_STYLE_OVERRIDE=adwaita" >> ~/.bashrc
echo "SAL_USE_VCLPLUGIN=gtk4" >> ~/.bashrc
source ~/.bashrc
sudo systemctl enable --now libvirt.socket
sudo systemctl enable --now power-profiles-daemon.service

