# archlinux-installer

## Description

This is a custom installer script for Arch Linux.

![screenshot](https://raw.githubusercontent.com/dotdc/media/main/archlinux-installer/archlinux-installer-screenshot.png "Archlinux-installer screenshot")

I made this installer for my personal use, feel free to fork and build your own.

This installer will:

- Format your disk and create 2 partitions:
  - A partition for the `EFI` (mounted on `/boot`)
  - A partition for the system (optionally `LUKS` encrypted)
- Configure LVM with 3 Logical Volumes (LVs):
  - `root` (`/`)
  - `home` (`/home`)
  - `swap`
- Configure the system
- Create a user/password
- Change the root password
- Install packages, `yay` and some `AUR` packages
- Install the `systemd-boot` bootloader (no support for bios)
- Optionally run the desktop post-installer (Hyprland, dotfiles, AUR packages...)

⚠️ This installer will format your disk! I will not be responsible for any data loss or damage to your computer.

## Configuration

`config-variables.sh` : Configuration file (install type, install mode, LUKS, packages, locale, timezone, user, hostname...)

## Usage

Once you have booted on Archlinux ISO :

```console
loadkeys fr
pacman -Sy git
git clone https://github.com/dotdc/archlinux-installer
cd archlinux-installer
./archlinux-installer.sh
```

In `auto` mode, the installer will run without prompts and reboot when done.
In `manual` mode, follow the steps!

## Desktop

With `install_type="desktop"`, the post-installer sets up a Wayland desktop:

- [Hyprland](https://hypr.land) started by `greetd` + `tuigreet` as a `uwsm` session
- [Ghostty](https://ghostty.org) terminal, Waybar, hyprlauncher, mako, hyprlock and hypridle
- A few GNOME apps (Files, Evince, Loupe...) and tray applets for network and bluetooth

The installer only installs packages and enables services. The configuration comes from the [dotfiles](https://github.com/dotdc/dotfiles) cloned at the end of the post-install.
The `dotfiles/` directory of this repository holds the minimal configuration files (`~/.config/hypr`, `~/.config/waybar`, `~/.config/autostart`) to copy there.
Without them, Hyprland starts with its stock configuration, which expects `kitty` and `dolphin`.

New to Hyprland? Read the [guide for GNOME users](docs/hyprland-guide.md).

## Contributing

Feel free to contribute to this project:

- Create an `Issue` to make a feature request, report a bug or share an idea.
- Create a `Pull Request` if you want to share code or anything useful to this project.
