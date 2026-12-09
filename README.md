# AR-OS v0.5.1.1

AR-OS v0.5.1.1 is an experimental Alpine Linux x86_64 desktop project with an improved, guided setup flow and a built-in Galculator launcher.

> AR-OS setup configures an **already-installed Alpine Linux system**. It is not a disk installer and will not partition, format, or erase drives. Back up important data before installing packages or changing desktop settings.

## Improved setup

1. Install Alpine Linux using its official installation instructions and complete `setup-alpine`.
2. Boot the installed Alpine system, sign in as root, and verify networking/repositories.
3. Run the preflight-only check first if you like:

   ```sh
   sh scripts/install.sh --check-only
   ```

4. Download the project and run the guided installer:

   ```sh
   apk add git
   cd /tmp
   git clone https://github.com/Ar-programmin/ar-os-.git
   cd ar-os-
   sh scripts/install.sh
   ```

The installer checks Alpine, architecture, free disk space, memory, and repository configuration, then asks before proceeding. `--check-only` makes no changes. `--yes` skips the interactive confirmation for scripted use, but still does not perform disk or account operations:

```sh
sh scripts/install.sh --yes
```

Setup installs packages from the configured Alpine repositories and configures the desktop. Existing tint2, Openbox autostart, hostname, and MOTD files are backed up with `.ar-os-v0.5.1.1-backup` suffixes before replacement. The installer does not create user accounts, set passwords, or install Alpine onto a disk.

After setup, sign in as your regular user on a local console and run:

```sh
startx
```

## Desktop

- Openbox window manager and tint2 taskbar
- PCManFM desktop and the current AR-OS wallpaper
- Application launcher, Files, Task Manager, App Shop, and Terminal
- Calculator: choose it from the AR-OS menu or run `ar-os-calculator` (Galculator)

Resource use and package availability depend on hardware and Alpine repositories.

## Wallpapers for v0.5.1.1

The two supplied landscape images are intended as selectable desktop backgrounds. To include the exact photographs in the repository/build, add them as `config/backgrounds/mountain.jpg` and `config/backgrounds/meadow.jpg` (or provide direct image URLs). The chat attachments are not available to the repository file-writing tool as raw image files, so they cannot be embedded faithfully from this turn alone. The setup continues to use the included AR-OS wallpaper until those image assets are added.

## Optional ISO build

The ISO build is experimental. Build only on Alpine Linux x86_64, then test in a virtual machine before relying on it. It is separate from the installed-system setup described above.

```sh
sudo -i
apk add git alpine-sdk alpine-conf mtools dosfstools syslinux xorriso squashfs-tools grub-bios grub-efi
setup-apkrepos -f
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/build-iso.sh
```

A successful build does not guarantee compatibility with every device or firmware.

## Project map

- `scripts/install.sh` — guided setup with `--check-only` and `--yes`
- `scripts/preflight.sh` — read-only system and repository checks
- `scripts/configure.sh` — package installation and desktop setup with config backups
- `scripts/ar-os-calculator` — Galculator launcher
- `config/packages.txt` — desktop package manifest
- `config/ar-os-wallpaper.svg` — included default wallpaper
- `scripts/build-iso.sh` — experimental ISO build entry point

## License

No project-wide software license has been selected. Alpine Linux and third-party packages retain their original licenses.
