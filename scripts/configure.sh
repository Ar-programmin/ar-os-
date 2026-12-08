#!/bin/sh
# Install AR-OS v0.3 on an existing Alpine Linux system.
# This script does not partition disks, format filesystems, or disable services.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run this script as root (for example: doas sh scripts/configure.sh)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.3 requires an installed Alpine Linux system." >&2
    exit 1
fi

apk add --no-cache xorg-server xinit openbox tint2 pcmanfm xterm xmessage
install -d /usr/local/bin /etc/xdg/tint2 /usr/share/applications
install -m 0755 "$(dirname "$0")/ar-os" /usr/local/bin/ar-os
install -m 0755 "$(dirname "$0")/ar-os-session" /usr/local/bin/ar-os-session
install -m 0755 "$(dirname "$0")/ar-os-menu" /usr/local/bin/ar-os-menu
install -m 0755 "$(dirname "$0")/ar-os-files" /usr/local/bin/ar-os-files
install -m 0755 "$(dirname "$0")/ar-os-memory" /usr/local/bin/ar-os-memory
install -m 0644 "$(dirname "$0")/../config/tint2rc" /etc/xdg/tint2/ar-os.tint2rc

cat > /usr/share/applications/ar-os-menu.desktop <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=AR-OS Applications
Comment=Open the AR-OS app launcher
Exec=ar-os-menu
Icon=applications-system
Terminal=false
Categories=System;
DESKTOP
cat > /usr/share/applications/ar-os-files.desktop <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Files
Comment=Browse files and folders
Exec=ar-os-files
Icon=system-file-manager
Terminal=false
Categories=System;FileManager;
DESKTOP
cat > /usr/share/applications/ar-os-terminal.desktop <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Terminal
Comment=Open a command-line terminal
Exec=xterm
Icon=utilities-terminal
Terminal=false
Categories=System;TerminalEmulator;
DESKTOP

printf '%s\n' 'ar-os' > /etc/hostname
if command -v hostname >/dev/null 2>&1; then hostname ar-os; fi
cat > /etc/motd <<'MOTD'
Welcome to AR-OS v0.3 (Alpine Linux)
Log in as a regular user and type ar-os to start the desktop.
MOTD
printf '%s\n' 'AR-OS v0.3 installed. Log in as a regular user on a local console and run ar-os.'
