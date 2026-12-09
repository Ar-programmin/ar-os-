# AR-OS v0.5.1.1

AR-OS v0.5.1.1 is an experimental Alpine Linux x86_64 desktop project with an improved guided setup flow, calculator, and a blue underwater desktop background.

> AR-OS setup configures an already-installed Alpine Linux system. It is not a disk installer and does not partition, format, or erase drives. Back up important data before package installation or desktop changes.

## Desktop

- Original blue aquatic wallpaper bundled in the repository
- Openbox window manager and tint2 taskbar
- PCManFM desktop
- Application launcher, Files, Task Manager, App Shop, and Terminal
- Galculator launcher

## Install onto an existing Alpine system

```sh
apk add git
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/install.sh --check-only
sh scripts/install.sh
```

Use `sh scripts/install.sh --yes` for scripted setup after reviewing the script and preflight output. The installer never partitions or formats disks and never creates accounts or passwords.

It performs read-only preflight checks, asks for confirmation, and backs up existing tint2, Openbox, hostname, and MOTD settings before replacing them.

After setup:

```sh
startx
```

Sign in as a regular user; do not run the desktop session as root.

## Wallpaper

The default AR-OS wallpaper is `config/ar-os-wallpaper.svg`. It is an original blue underwater-style SVG, so it is bundled locally and requires no external image host.

The setup installs it at:

```text
/usr/share/backgrounds/ar-os/ar-os-v0.5.1.1.svg
```

Openbox autostart uses `feh --bg-fill` and falls back to a blue desktop if `feh` cannot render the SVG.

## Calculator

Choose Calculator in the AR-OS launcher or run:

```sh
ar-os-calculator
```

The package manifest includes Galculator.

## Optional ISO build

```sh
sudo -i
apk add git alpine-sdk alpine-conf mtools dosfstools syslinux xorriso squashfs-tools grub-bios grub-efi
setup-apkrepos -f
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/build-iso.sh
```

Testing in a virtual machine is strongly recommended before hardware use.

## License

No project-wide software license has been selected. Alpine Linux and third-party packages retain their original licenses.
