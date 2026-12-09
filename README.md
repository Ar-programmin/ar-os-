# AR-OS v0.6 — modern blue desktop

AR-OS v0.6 refreshes the desktop with a locally bundled, blue abstract wallpaper and a modern glass-blue taskbar inspired by familiar desktop layouts. It is an Alpine Linux x86_64 desktop project based on Openbox, tint2, and PCManFM.

## Wallpaper reliability

The wallpaper is included as `config/ar-os-wallpaper.svg`; no external URLs or image-host availability are required. Setup installs the SVG under `/usr/share/backgrounds/ar-os/`. At login, `ar-os-wallpaper` converts it to a PNG with `rsvg-convert` before applying it with `feh`. This avoids relying on SVG decoding in feh. If conversion or rendering fails, the desktop safely falls back to a solid blue background.

## Install on an existing Alpine system

AR-OS setup configures an existing Alpine installation. It is **not** an operating-system disk installer and will not partition, format, or erase disks or create/change user accounts.

1. Install Alpine Linux using Alpine's installer and complete `setup-alpine`.
2. Boot into Alpine, log in as root, and confirm the network and repositories work.
3. Run a read-only preflight, then download and install AR-OS:

   ```sh
   sh scripts/install.sh --check-only
   apk add git
   cd /tmp
   git clone https://github.com/Ar-programmin/ar-os-.git
   cd ar-os-
   sh scripts/install.sh
   ```

The guided setup asks for confirmation and preserves backups of existing desktop configuration. For reviewed automation, `sh scripts/install.sh --yes` skips the prompt. After setup, sign in as a regular user and run `startx`.

## Desktop features

- Blue abstract wallpaper with an automatic PNG conversion and solid-color fallback
- Translucent blue bottom taskbar with app launchers, running-window area, tray, and clock
- Openbox window manager and PCManFM desktop
- AR-OS app menu, Files, Task Manager, Calculator, Terminal, and App Shop shortcuts
- Galculator

## Optional ISO build

The ISO build is experimental; test it in a VM before relying on it. Build on Alpine Linux x86_64 with network access:

```sh
sudo -i
apk add git alpine-sdk alpine-conf mtools dosfstools syslinux xorriso squashfs-tools grub-bios grub-efi
setup-apkrepos -f
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/build-iso.sh
```

A successful build is not a guarantee of compatibility with all firmware or hardware.

## License

No project-wide software license has been selected. Alpine Linux and third-party packages retain their original licenses.
