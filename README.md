# AR-OS v0.5

AR-OS v0.5 is an experimental Alpine Linux x86_64 graphical desktop project. It uses Openbox and tint2 to provide a lightweight desktop with an original blue aquatic wallpaper, compact bottom taskbar, clock, and resource widgets.

> This repository provides build and configuration scripts. It does not guarantee that every generated image is bootable on every machine or that third-party web applications will run identically to desktop operating systems.

## Desktop

- Light blue aquatic work area
- Compact translucent taskbar at the bottom
- Application launcher, Files, Task Manager, App Shop, and Terminal shortcuts
- Conky clock and system-resource widget
- PCManFM desktop support
- Optional digital clock window
- Approximately 1.1 GiB idle RAM target
- Approximately 2–2.5 GB base disk target

Chromium and other large applications are optional. Browsers and web games can require substantially more memory.

## Build the ISO

Build on an Alpine Linux x86_64 host with network access:

```sh
sudo -i
apk add git alpine-sdk alpine-conf mtools dosfstools syslinux xorriso squashfs-tools grub-bios grub-efi
setup-apkrepos -f
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/build-iso.sh
```

The script must be run as root. A successful build writes `dist/ar-os-v0.5-x86_64.iso` and a SHA-256 checksum.

## Test in QEMU

```sh
qemu-system-x86_64 -m 1024 -smp 2 -cdrom dist/ar-os-v0.5-x86_64.iso -boot d
```

Use 2048 MiB during initial testing if 1024 MiB does not boot reliably. Add `-enable-kvm` only when KVM is available and working.

## Repository layout

- `build/ar-os.profile` — Alpine ISO package profile
- `config/ar-os-wallpaper.svg` — original AR-OS v0.5 blue wallpaper
- `config/tint2rc` — bottom taskbar configuration
- `scripts/ar-os-desktop` — desktop widget launcher
- `scripts/ar-os-clock` — clock application
- `scripts/setup-v05.sh` — Conky and desktop icon setup
- `scripts/configure.sh` — installed-system configuration
- `scripts/build-iso.sh` — ISO build entry point
- `scripts/validate-iso.sh` — basic ISO validation

## Web applications

YouTube and Roblox are not native desktop ports. The App Shop provides web shortcuts and optional browser installation where Alpine repositories support it. Google Chrome is not an official Alpine/musl package, and Roblox is not officially supported on Alpine Linux.

## License

No project-wide software license has been selected yet. Alpine Linux and third-party packages retain their original licenses.
