# AR-OS v0.6.1 Lite

AR-OS v0.6.1 Lite adds a Windows 7-inspired start dock, session menu, taskbar, desktop widgets, and reliable local wallpaper rendering to Alpine Linux.

## New desktop features

- Windows 7 Lite-style bottom taskbar and Start menu
- Glass-blue local wallpaper with PNG conversion and solid-blue fallback
- Pinned Applications: Files, Task Manager, Calculator, Terminal, and App Shop
- AR-OS session menu for logout, reboot, and shutdown prompts
- Desktop clock and resource Conky panel
- Existing configuration backups before replacement

## Installation

The installer configures an existing Alpine installation. It does not partition or format disks or change accounts/passwords.

```sh
sh scripts/install.sh --check-only
sh scripts/install.sh
```

Use `sh scripts/install.sh --yes` for reviewed automated setup. After setup, sign in as a regular user and run `startx`.

## Wallpaper fix

`ar-os-wallpaper` first converts `config/ar-os-wallpaper.svg` to a cached PNG with `rsvg-convert`, then applies it with `feh --bg-fill`. It retries the SVG source and finally uses `xsetroot -solid '#0877c6'`. This does not depend on external image URLs.

## License

No project-wide software license has been selected. Alpine Linux and third-party packages retain their original licenses.
