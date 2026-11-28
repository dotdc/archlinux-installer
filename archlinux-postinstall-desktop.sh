#!/bin/bash
################################################################################
# Author  : David Calvert
# Purpose : Arch Linux custom desktop post-installer
# GitHub  : https://github.com/dotdc/archlinux-installer
################################################################################

set -e

################################################################################
# Source variables
################################################################################

. config-variables.sh

################################################################################
# Desktop Post-install
################################################################################

# Install all packages
echo -e "[${B}INFO${W}] Install desktop ${Y}pacman${W} packages"
pacman -Syu --color auto "${hyprland_packages[@]}" "${gnome_packages[@]}" "${desktop_packages[@]}"

# Login manager: greetd + tuigreet, starting Hyprland as a uwsm-managed session
# The command is the Exec line of /usr/share/wayland-sessions/hyprland-uwsm.desktop
echo -e "[${B}INFO${W}] Configure ${Y}greetd${W}"
echo -e "[terminal]
vt = 1

[default_session]
command = \"tuigreet --time --remember --cmd 'uwsm start -e -D Hyprland hyprland.desktop'\"
user = \"greeter\"" > /etc/greetd/config.toml

# Unlock the GNOME keyring with the login password (GDM used to do this)
echo -e "-auth      optional     pam_gnome_keyring.so
-session   optional     pam_gnome_keyring.so auto_start" >> /etc/pam.d/greetd

# Install yay
echo -e "[${B}INFO${W}] Install ${Y}yay${W}"
cd /tmp
git clone https://aur.archlinux.org/yay.git
cd yay
chown -R ${username}: .
sudo -u ${username} makepkg -si

# Install AUR Packages
echo -e "[${B}INFO${W}] Install ${Y}AUR${W} packages"
sudo -u ${username} yay -S --color auto "${aur_packages[@]}"

# Start services
echo -e "[${B}INFO${W}] Enable systemctl services"
systemctl enable greetd
systemctl enable NetworkManager
systemctl enable bluetooth
systemctl enable nftables
systemctl enable docker
systemctl enable cups

# Install dotfiles for user (they provide the Hyprland, waybar... configuration)
mkdir -p /home/${username}/Documents/workspace/repos/
cd /home/${username}/Documents/workspace/repos/
git clone -b hyprland https://github.com/dotdc/dotfiles
cd dotfiles
su ${username} -c "make all"
chown -R ${username}: /home/${username}

# Reboot
echo -e "[${B}INFO${W}] Post-install complete!"
echo -e "[${B}INFO${W}] Type ${Y}CTRL+D${W} and ${Y}reboot${W} to reboot in Arch!"
