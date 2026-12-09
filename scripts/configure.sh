#!/bin/sh
# Install AR-OS v0.4 desktop and preconfigure its application shortcuts.
# Does not partition disks, format filesystems, or disable services.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root (for example: doas sh scripts/configure.sh)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.4 requires an installed Alpine Linux system." >&2
    exit 1
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
# Chromium is intentionally optional to keep the base install smaller.
apk add --no-cache xorg-server xinit openbox tint2 pcmanfm xterm xmessage dialog procps
install -d /usr/local/bin /etc/xdg/tint2 /usr/share/applications
for app in ar-os ar-os-session ar-os-menu ar-os-files ar-os-memory ar-os-app-shop ar-os-task-manager; do
    install -m 0755 "$script_dir/$app" "/usr/local/bin/$app"
done
install -m 0644 "$script_dir/../config/tint2rc" /etc/xdg/tint2/ar-os.tint2rc

write_desktop() {
    filename=$1
    title=$2
    comment=$3
    command=$4
    icon=$5
    cat > "/usr/share/applications/$filename.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=$title
Comment=$comment
Exec=$command
Icon=$icon
Terminal=false
Categories=System;
DESKTOP
}
write_desktop ar-os-menu 'AR-OS Applications' 'Open the AR-OS app launcher' ar-os-menu applications-system
write_desktop ar-os-files 'Files' 'Browse files and folders' ar-os-files system-file-manager
write_desktop ar-os-terminal 'Terminal' 'Open a command-line terminal' xterm utilities-terminal
write_desktop ar-os-app-shop 'App Shop' 'Web apps and optional Chromium browser' ar-os-app-shop applications-internet
write_desktop ar-os-task-manager 'Task Manager' 'Inspect memory and running processes' ar-os-task-manager utilities-system-monitor

printf '%s\n' 'ar-os' > /etc/hostname
if command -v hostname >/dev/null 2>&1; then hostname ar-os; fi
cat > /etc/motd <<'MOTD'
Welcome to AR-OS v0.4 (Alpine Linux)
Log in as a regular user and type ar-os to start the desktop.
MOTD
printf '%s\n' 'AR-OS v0.4 configured. Log in as a regular user on a local console and run ar-os.'
printf '%s\n' 'Optional Chromium and installed disk size depend on your choices and hardware.'
