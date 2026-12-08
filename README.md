# AR-OS v0.3

AR-OS is a lightweight Alpine Linux configuration. Version 0.3 adds an original, compact graphical desktop: a blue bottom panel, application launcher, window controls, desktop icons, and a familiar file manager. The design takes broad inspiration from classic desktop layouts; it does not copy Windows assets or code.

## Memory goal

The goal is to keep a typical idle setup below **1.2 GiB (1229 MiB)**, but this is not guaranteed. Memory use depends on the computer, kernel, graphics drivers, and open applications. AR-OS uses Alpine Linux with Openbox, tint2, PCManFM, and xterm rather than a heavyweight desktop environment. `ar-os-memory` reports total and available RAM and whether total RAM is below the goal; it does not enforce a memory cap.

## Desktop

The desktop is an X11 session using Openbox for windows, tint2 for the panel, and PCManFM for desktop icons and file browsing. The panel includes a small app launcher, Files and Terminal shortcuts, and a clock. The app launcher also opens the memory status tool. These are separate open-source components configured by AR-OS, not a new kernel or a custom bootable ISO.

## Install on Alpine Linux

Use an installed Alpine Linux system. For a first test, use a virtual machine or spare device. The Alpine installer can format the disk you select; do not select a disk containing data you need.

As root, clone the repository and run:

```sh
apk add git
git clone https://github.com/Ar-programmin/ar-os-/
cd ar-os-
sh scripts/configure.sh
```

Create or use a regular user account, log in on a local text console, and start the desktop with:

```sh
ar-os
```

The first start runs `startx`; after the desktop is running, `ar-os` opens the launcher. Exit the desktop from Openbox's right-click menu. Run `ar-os-files` to open the graphical file manager directly and `ar-os-memory` to inspect RAM.

The installer installs Xorg, Openbox, tint2, PCManFM, and xterm. Graphics hardware may need an additional driver appropriate for the device. It does not partition or format disks, disable services, or automatically start a graphical login manager.

## Project layout

- `scripts/configure.sh` — installs the desktop packages and AR-OS commands.
- `scripts/ar-os` — starts the desktop or opens its app launcher when already in X.
- `scripts/ar-os-session` — starts the panel, desktop icons, and Openbox session.
- `scripts/ar-os-menu` — compact graphical app launcher.
- `scripts/ar-os-files` — opens PCManFM.
- `scripts/ar-os-memory` — memory status with the 1.2 GiB target.
- `config/tint2rc` — AR-OS panel appearance and launchers.

## License

No license has been selected yet.
