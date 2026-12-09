# AR-OS v0.4.1.1

AR-OS v0.4.1.1 is an experimental Alpine Linux-based graphical desktop project for x86_64. It includes lightweight desktop scripts, App Shop placeholders, a Task Manager, and a reproducible ISO build using Alpine's standard `mkimage` tooling.

## Important scope

This repository provides a build recipe. It does **not** guarantee that a generated image is complete, bootable, or compatible with every firmware or virtual machine. Build and test the image on a genuine Alpine Linux x86_64 host before distributing it.

Resource targets are goals, not enforcement limits:

- idle RAM: approximately 1.1 GiB
- base disk: approximately 2–2.5 GB
- Chromium: optional and not installed in the base image
- browsers and video apps can use substantially more RAM

## Build the ISO

On an Alpine Linux x86_64 host:

```sh
sudo -i
apk add git alpine-sdk alpine-conf mtools dosfstools syslinux xorriso squashfs-tools grub-bios grub-efi
setup-apkrepos -f
setup-disk -c
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/build-iso.sh
```

The script must be run as root. Its output is written under `dist/`.

## Build result

A successful build produces an ISO that must be tested in QEMU or VirtualBox with an appropriate firmware mode. Keep at least 4 GB of virtual disk and 1 GB RAM for initial testing.

The build uses Alpine package repositories to assemble the root filesystem. Package availability and downloaded package sizes vary, so the 2–2.5 GB disk target is not guaranteed.

## Installed desktop

- Openbox window manager
- tint2 compact panel
- PCManFM file manager
- Xorg and xterm
- AR-OS launcher
- AR-OS App Shop
- AR-OS Task Manager
- optional Chromium installation through App Shop

YouTube and Roblox are web shortcuts, not native Linux ports. Google Chrome has no native Alpine/musl package, and Roblox Player is not officially supported on Alpine Linux.

## Repository layout

- `build/ar-os.profile` — Alpine mkimage profile
- `build/overlay/etc/*` — generated system defaults
- `scripts/build-iso.sh` — complete Alpine ISO build entry point
- `scripts/validate-iso.sh` — basic ISO checks
- `scripts/configure.sh` — installed-system configuration
- `scripts/install.sh` — install entry point
- `scripts/preflight.sh` — resource and prerequisite check

## Test in QEMU

After the ISO is generated:

```sh
qemu-system-x86_64 -m 1024 -smp 2 -cdrom dist/ar-os-v0.4.1.1-x86_64.iso -boot d -enable-kvm
```

Omit `-enable-kvm` if KVM is unavailable. Use 2048 MiB initially if 1024 MiB does not boot reliably.

## License

No software license has been selected yet. Alpine Linux and third-party packages retain their original licenses.
