#!/bin/bash

# server or desktop
install_type="server"

# manual or auto
install_mode="auto"

# luks or no-luks
luks="false"

if [[ "${luks}" == "true" ]] ; then
    part_name="LUKS-SYSTEM"
    lvm_name="cryptlvm"
else
    part_name="SYSTEM"
    lvm_name="lvm"
fi

################################################################################
# Default variables
################################################################################

# Colors
W='\e[0m'  # White
R='\e[91m' # Red
G='\e[92m' # Green
B='\e[96m' # Blue
Y='\e[93m' # Yellow

# LVM Configuration
create_home_fs="true"

lv_swap_size="16G"
lv_root_size="150G"
lv_home_size="100%FREE"

# Configuration
keymap="fr"
hostname="laptop"
timezone="Europe/Paris"
locale="en_US"
username="david"
username_default_password="d0tDC"
root_default_password="dr00tDC"

# Default packages
declare -a default_packages=(
    "ansible"
    "bash-completion"
    "dmidecode"
    "ethtool"
    "git"
    "htop"
    "inetutils"
    "jq"
    "plocate"
    "nftables"
    "openbsd-netcat"
    "openssh"
    "tmux"
    "tree"
    "vim"
    "wget"
)

################################################################################
# Desktop variables
################################################################################

# Gnome favorite apps
# Can be found in /usr/share/applications/
favorite_apps="['org.gnome.Terminal.desktop', 'nautilus.desktop', 'brave-browser.desktop', 'vivaldi-stable.desktop', 'firefox.desktop', 'visual-studio-code.desktop', 'notion.desktop', 'spotify.desktop', 'slack.desktop', 'discord.desktop', 'scummvm.desktop']"

# Desktop specific packages
declare -a desktop_packages=(
    "alsa-utils"
    "argocd"
    "aws-cli-v2"
    "bind"
    "bluez"
    "bluez-utils"
    "brasero"
    "btrfs-progs"
    "chromium"
    "cilium-cli"
    "cups"
    "cups-pdf"
    "discord"
    "docker"
    "evince"
    "exfatprogs"
    "filezilla"
    "firefox"
    "fprintd"
    "gdm"
    "gimp"
    "github-cli"
    "gnome"
    "gnome-tweaks"
    "go"
    "gparted"
    "helm"
    "ipcalc"
    "iw"
    "k9s"
    "kind"
    "kubeadm"
    "kubectl"
    "libreoffice-fresh-fr"
    "mimir"
    "networkmanager"
    "nfs-utils"
    "pacman-contrib"
    "packer"
    "prometheus"
    "qt5-wayland"
    "ruff"
    "rust"
    "rust-analyzer"
    "rust-wasm"
    "rxvt-unicode"
    "scummvm"
    "shellcheck"
    "terraform"
    "unrar"
    "unzip"
    "usbutils"
    "uv"
    "valgrind"
    "vivaldi"
    "vivaldi-ffmpeg-codecs"
    "vlc"
    "webp-pixbuf-loader"
    "wireguard-tools"
    "xdg-desktop-portal"
    "xdg-desktop-portal-gnome"
    "xorg"
    "xorg-server"
    "yamllint"
    "zig"
    "zip"
    "zsh"
)

# AUR packages
declare -a aur_packages=(
    "1password"
    "brave-bin"
    "chrome-gnome-shell"
    "claude-desktop"
    "cura-bin"
    "dosbox-staging"
    "helm-docs"
    "notion-app-electron"
    "slack-desktop"
    "visual-studio-code-bin"
    "zinit"
)
