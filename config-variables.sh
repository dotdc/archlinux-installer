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

# Hyprland desktop (Wayland session and its companions)
declare -a hyprland_packages=(
    "brightnessctl"              # Brightness keys
    "ghostty"                    # Terminal
    "greetd"                     # Login manager
    "greetd-tuigreet"            # Login greeter
    "grim"                       # Screenshots
    "hypridle"                   # Idle management (lock, screen off, suspend)
    "hyprland"                   # Wayland compositor
    "hyprlauncher"               # Application launcher
    "hyprlock"                   # Lock screen
    "hyprpolkitagent"            # Password prompts for privileged actions
    "mako"                       # Notifications
    "noto-fonts"                 # Default UI font
    "noto-fonts-emoji"
    "pipewire-jack"              # Audio (JACK apps through PipeWire, instead of jack2)
    "pipewire-pulse"             # Audio
    "playerctl"                  # Media keys
    "qt5-wayland"
    "qt6-wayland"
    "slurp"                      # Screenshots (region selection)
    "uwsm"                       # Runs Hyprland as a systemd user session
    "waybar"                     # Top bar
    "wireplumber"                # Audio
    "wl-clipboard"               # Clipboard from the command line
    "xdg-desktop-portal"
    "xdg-desktop-portal-gtk"     # File picker
    "xdg-desktop-portal-hyprland" # Screen sharing
    "xdg-user-dirs"              # ~/Documents, ~/Pictures...
    "xorg-xwayland"              # X11 apps on Wayland
)

# GNOME apps kept on top of Hyprland
declare -a gnome_packages=(
    "blueman"                    # Bluetooth (tray + manager)
    "evince"                     # PDF viewer
    "file-roller"                # Archives
    "gnome-calculator"
    "gnome-keyring"              # Secrets (browsers, VS Code, 1Password...)
    "gnome-text-editor"
    "gvfs"                       # Trash and removable drives in Nautilus
    "loupe"                      # Image viewer
    "nautilus"                   # Files
    "network-manager-applet"     # Network (tray + connection editor)
    "pavucontrol"                # Sound settings
)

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
    "exfatprogs"
    "filezilla"
    "firefox"
    "fprintd"
    "gimp"
    "github-cli"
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
    "ruff"
    "rust"
    "rust-analyzer"
    "rust-wasm"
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
    "yamllint"
    "zig"
    "zip"
    "zsh"
)

# AUR packages
declare -a aur_packages=(
    "1password"
    "brave-bin"
    "claude-desktop"
    "cura-bin"
    "dosbox-staging"
    "helm-docs"
    "notion-app-electron"
    "slack-desktop"
    "visual-studio-code-bin"
    "zinit"
)
