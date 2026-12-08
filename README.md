# AR-OS v0.2

AR-OS is a small, console-first operating system configuration based on Alpine Linux. Version 0.2 adds a simple terminal interface and a lightweight files app while keeping the default installation free of a graphical desktop.

> **RAM note:** Actual memory use depends on hardware, kernel, drivers, and running programs. AR-OS aims to stay lightweight, but cannot guarantee every workload will remain below 1.5 GB. Check with `ar-os-memory`.

## What's new in v0.2

- **AR-OS Files:** a keyboard-driven file picker for browsing folders, viewing and editing files, creating files and folders, copying, moving, and deleting files.
- **Simple interface:** a text-based menu launched with `ar-os`.
- **Low overhead:** the interface uses Alpine's `dialog` package; no graphical desktop is installed.
- Keeps the `ar-os-memory` RAM status command.

AR-OS is an Alpine-based configuration, not a separately written kernel or custom bootable ISO. The interface requires a terminal. The file manager operates with the permissions of the user who launches it; use a regular user account rather than root for everyday file browsing.

## Try it in a virtual machine

1. Download an Alpine Linux ISO from [alpinelinux.org/downloads](https://alpinelinux.org/downloads/).
2. Create a virtual machine with at least 512 MiB RAM (1 GiB recommended), one CPU, and a virtual disk. Boot the ISO and run `setup-alpine`.
3. Choose a standard installation and a disk you are willing to erase. **The Alpine installer can format the disk you select.** For a first test, use a VM or spare device, not a disk containing data you need.
4. Reboot into Alpine, sign in as root, and install Git if needed:

   ```sh
   apk add git
   git clone https://github.com/Ar-programmin/ar-os-v0.1.git
   cd ar-os-v0.1
   sh scripts/configure.sh
   reboot
   ```

5. Create or sign in to a regular user account, then launch the interface with `ar-os`. Choose **Files** to browse, or **Memory status** to check RAM. You can also launch `ar-os-files` or `ar-os-memory` directly.

## Configure an existing Alpine install

Run `sh scripts/configure.sh` as root on Alpine Linux. It installs the small `dialog` package and AR-OS commands, sets the hostname to `ar-os`, and updates the welcome message. Internet access is needed for package installation. The script does not partition or format disks, install a graphical desktop, or disable services.

## RAM target

The target is **less than 1.5 GB (1536 MiB)**. `ar-os-memory` shows total and available memory and reports whether total RAM is below that target. This is a status check, not a hard memory limit. Actual usage changes with hardware, drivers, and applications.

## Project layout

- `scripts/configure.sh` — repeatable configuration for an installed Alpine system.
- `scripts/ar-os` — small text menu for the Files and Memory apps.
- `scripts/ar-os-files` — terminal file manager.
- `scripts/ar-os-memory` — memory status utility.

## License

No license has been selected yet.
