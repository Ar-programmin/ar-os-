# AR-OS v0.1

AR-OS is a small, console-first operating system built on Alpine Linux. Version 0.1 aims to run comfortably on machines with less than 1.5 GB of RAM by starting with a minimal Alpine installation and avoiding a desktop environment and unnecessary background services.

> **RAM note:** Actual memory use depends on hardware, kernel, drivers, and anything you install or run. AR-OS targets low idle memory use; it cannot guarantee that every workload stays below 1.5 GB. Check the live system with `free -h` and `ar-os-memory`.

## What v0.1 includes

- Alpine Linux as the maintained Linux distribution and kernel base.
- A minimal, text-only installation (no graphical desktop by default).
- A small configuration script that sets the system identity and installs a RAM-status command.
- A memory check that reports total RAM, available RAM, and whether total RAM is below the 1.5 GiB target.

This first release is an Alpine-based OS configuration, not a separately written kernel or a custom bootable ISO.

## Try it in a virtual machine

1. Download an Alpine Linux ISO from [alpinelinux.org/downloads](https://alpinelinux.org/downloads/).
2. Create a virtual machine with at least 512 MiB RAM (1 GiB recommended), one CPU, and a virtual disk. Boot the ISO and run `setup-alpine`.
3. Choose a standard installation and a disk you are willing to erase. **The Alpine installer can format the disk you select.** For a first test, use a VM or spare device, not a disk containing data you need.
4. Reboot into the installed Alpine system, sign in as root, and install Git if needed:

   ```sh
   apk add git
   git clone https://github.com/Ar-programmin/ar-os-v0.1.git
   cd ar-os-v0.1
   sh scripts/configure.sh
   reboot
   ```

5. After reboot, check memory with `ar-os-memory` or `free -h`.

## Configure an existing Alpine install

Run `sh scripts/configure.sh` as root on Alpine Linux. The script sets the hostname to `ar-os`, writes an AR-OS welcome message, and installs `/usr/local/bin/ar-os-memory`. It does not partition or format disks, install a desktop, or disable services.

## RAM target

The 1.5 GB target is **1536 MiB**. `ar-os-memory` displays the system's total and currently available memory and clearly reports whether total RAM is below that target. It is a status check, not a hard memory limit. Keep the installation console-only and avoid memory-heavy applications to maintain a low footprint.

## Project layout

- `scripts/configure.sh` — safe, repeatable configuration for an installed Alpine system.
- `scripts/ar-os-memory` — POSIX shell memory status utility.

## License

No license has been selected yet.
