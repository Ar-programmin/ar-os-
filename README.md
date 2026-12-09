# AR-OS v0.4

AR-OS is a lightweight desktop setup based on Alpine Linux. Version 0.4 adds an app shop for web apps, a task manager, and a pre-install configuration script. The desktop keeps the compact Openbox/tint2 design.

## Resource targets (not guarantees)

- **Memory:** aim for an idle desktop below **1.1 GiB (1126 MiB)**. This is not a hard limit. Browsers, video playback, Roblox, hardware drivers, and other apps can exceed it; check live use in **Task Manager**.
- **Disk:** aim for an installation around **2–2.5 GB**. Exact usage depends on Alpine version, architecture, caches, drivers, and optional applications. Chromium is optional and consumes additional disk and RAM. This project does not yet produce a custom ISO or guarantee a fixed installed size.

## Apps and compatibility

- **Chromium** is available as an optional Alpine package through App Shop. It is the lightweight browser option, not Google Chrome.
- **YouTube** opens in Chromium when installed.
- **Google Chrome** opens Google's official download page. Google does not provide a native Alpine/musl package; do not install Debian/RPM packages on Alpine.
- **Roblox** opens the Roblox website. Roblox Player is not officially supported on Alpine Linux, so the website shortcut does not promise that games will run. Avoid unofficial clients or installers.

## Prepare and install

This repository provides a configuration script for an **already installed Alpine Linux system**; it is not a bootable installer. The script installs the desktop and writes application shortcuts before the first AR-OS session. It does not partition or format disks, disable services, or make a custom ISO. For a test, use a VM or spare device and do not select a disk containing data you need during Alpine setup.

After installing Alpine and logging in as root, run:

```sh
apk add --no-cache git
git clone https://github.com/Ar-programmin/ar-os-/
cd ar-os-
sh scripts/configure.sh
```

Create or use a regular user account. Log in on a local console and run `ar-os`. Use the launcher for Files, Terminal, Task Manager, and App Shop. Chromium can be installed from App Shop (the regular user needs `doas` permission); otherwise ask the administrator to run `apk add --no-cache chromium`.

## Included commands

- `ar-os` — start the desktop or open its app launcher.
- `ar-os-app-shop` — launch the browser/web shortcuts and view compatibility notes.
- `ar-os-task-manager` — inspect total/available RAM and processes sorted by resident memory.
- `ar-os-memory` — print a concise RAM report.
- `ar-os-files` — open the file manager.

The task manager is a lightweight process/RAM viewer, not a resource limiter. No app is installed without user/admin action from App Shop.

## Project layout

- `scripts/configure.sh` — installs dependencies and registers app shortcuts.
- `scripts/ar-os-menu` — desktop app launcher.
- `scripts/ar-os-app-shop` — optional Chromium install and web app shortcuts.
- `scripts/ar-os-task-manager` — RAM and process viewer.
- `scripts/ar-os-memory` — RAM report using the 1.1 GiB target.

## License

No license has been selected yet.
