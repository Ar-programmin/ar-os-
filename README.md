# AR-OS v0.4.1

AR-OS v0.4.1 packages the configuration and installation steps as repository files for an existing Alpine Linux installation. It keeps the v0.4 lightweight Openbox/tint2 desktop, App Shop, and Task Manager, with the same resource goals:

- **RAM goal:** about **1.1 GiB (1126 MiB)** for an idle desktop. This is a goal, not a cap or guarantee. Browser, YouTube video, Roblox website, graphics drivers, and other apps may exceed it. Chromium is not installed by default.
- **Disk goal:** about **2–2.5 GB** for a minimal configured system. Real installed size varies by Alpine release, architecture, existing packages, cache, drivers, and optional applications. The script does not enforce a fixed disk size. A 4 GB virtual disk is recommended to leave room for Alpine, package changes, and user files.

This repository is **not a bootable ISO** and does not automate disk partitioning. Install Alpine first, then use the included preflight and install scripts. Never run partitioning or formatting commands on a disk with data you need.

## Install

On an installed Alpine Linux system, sign in as root and run:

```sh
apk add --no-cache git
git clone https://github.com/Ar-programmin/ar-os-/
cd ar-os-
sh scripts/preflight.sh
sh scripts/install.sh
```

The install script reads the package list in `config/packages.txt`, installs those Alpine packages, installs the AR-OS commands and desktop shortcut configuration, and leaves Chromium optional to keep the base footprint lower. Review and edit that package list before installing if you want to customize the base set. It does not erase, partition, or format disks and does not disable services.

Create or use a regular user account. Log in on a local console and run `ar-os` to start the desktop. App Shop provides Chromium as an optional install, YouTube, Google Chrome's official download page, and the Roblox website. Chrome has no native Alpine/musl package; Roblox Player is not officially supported on Alpine. The web shortcuts do not claim those products will run as native apps.

## Included setup files

- `config/packages.txt` — desktop package manifest used by the installer.
- `config/resource-targets.conf` — documented RAM and disk targets.
- `config/tint2rc` — AR-OS panel configuration.
- `scripts/preflight.sh` — checks Alpine/root prerequisites and reports disk/RAM state before changes.
- `scripts/install.sh` — preflight plus configuration entry point.
- `scripts/configure.sh` — installs configured packages and app shortcuts.
- `scripts/ar-os-task-manager` — RAM and process viewer.
- `scripts/ar-os-app-shop` — optional browser and web-app launcher.

## Verify after install

Run `ar-os-task-manager` to inspect memory and processes, `ar-os-memory` for a summary, and `df -h /` to inspect root filesystem usage. Memory and disk vary with your machine and installed applications; the tools report current usage rather than enforcing the targets.

## License

No license has been selected yet.
