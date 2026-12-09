# AR-OS v0.5.1

AR-OS v0.5.1 is an experimental Alpine Linux x86_64 desktop project. It includes the blue Openbox/tint2 desktop, a calculator, and a safer, clearer guided installer for an **already-installed Alpine system**.

> The installer configures the current Alpine installation. It does not partition or format disks and is not an operating-system disk installer. Back up important data before changing system configuration. ISO builds are experimental and should be tested before use.

## Install AR-OS on Alpine

First install Alpine Linux using its official installer and complete `setup-alpine`. Boot the installed system, log in as root, and make sure networking and Alpine package repositories work. The AR-OS installer refuses to run on non-Alpine systems and asks for confirmation before installing packages or changing desktop configuration.

```sh
apk add git
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/install.sh
```

The script runs a resource preflight, asks you to confirm, installs the AR-OS desktop packages, and configures the desktop. It **does not** create users, change passwords, erase disks, partition drives, or format filesystems. Follow `setup-alpine` for those operating-system installation steps.

After installation, log in as your regular user on a local console and run:

```sh
startx
```

If X starts but the desktop does not, check that the user is in the `video` and `input` groups as appropriate for the device and review `/var/log/Xorg.0.log`.

## Desktop and apps

- Openbox window manager and tint2 taskbar
- Original blue aquatic wallpaper and PCManFM desktop
- AR-OS launcher, file manager, task manager, and App Shop shortcuts
- **Calculator** — launch it from the AR-OS app menu or run `ar-os-calculator`; it opens Galculator
- Terminal and clock utilities

The calculator requires the `galculator` Alpine package, which is included in the package manifest. Resource use varies by hardware and workload; the former idle RAM and disk figures are estimates, not guarantees.

## Optional ISO build

The ISO build is experimental. Build only on an Alpine Linux x86_64 host with network access and test the resulting image in a virtual machine before relying on it. The ISO is not the guided installer above; disk installation is still performed using Alpine's installer.

```sh
sudo -i
apk add git alpine-sdk alpine-conf mtools dosfstools syslinux xorriso squashfs-tools grub-bios grub-efi
setup-apkrepos -f
cd /tmp
git clone https://github.com/Ar-programmin/ar-os-.git
cd ar-os-
sh scripts/build-iso.sh
```

The build script reports the generated file location and checksum on success. A successful build has not been tested on every firmware or device.

## Repository map

- `scripts/install.sh` — guided, non-destructive configuration installer
- `scripts/preflight.sh` — checks Alpine prerequisites and reports resources
- `scripts/configure.sh` — installs packages and configures the desktop
- `scripts/ar-os-calculator` — Galculator launcher
- `scripts/ar-os-menu` — desktop application menu
- `config/packages.txt` — required package manifest
- `build/ar-os.profile` — Alpine ISO profile
- `scripts/build-iso.sh` — experimental ISO build entry point

## Web applications

YouTube and Roblox are web services, not native Linux desktop applications. Browser compatibility depends on available Alpine packages. Roblox is not officially supported on Alpine Linux.

## License

No project-wide software license has been selected. Alpine Linux and third-party packages retain their original licenses.
