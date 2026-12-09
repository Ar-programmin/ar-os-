#!/bin/sh
# Install and configure AR-OS desktop packages on an existing Alpine system.
# Does not partition disks, format filesystems, disable services, or make users.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root (for example: doas sh scripts/configure.sh)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.5.1.1 requires an installed Alpine Linux system." >&2
    exit 1
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
package_file="$script_dir/../config/packages.txt"
[ -r "$package_file" ] || { echo "Missing package manifest: $package_file" >&2; exit 1; }
packages=$(awk 'NF && $1 !~ /^#/ { printf "%s ", $1 }' "$package_file")
[ -n "$packages" ] || { echo "Package manifest is empty." >&2; exit 1; }
# Intentional word splitting: manifest contains one package name per line.
# shellcheck disable=SC2086
apk add --no-cache $packages

backup_existing() {
    target=$1
    if [ -e "$target" ] && [ ! -e "$target.ar-os-v0.5.1.1-backup" ]; then
        cp -a "$target" "$target.ar-os-v0.5.1.1-backup"
        printf 'Backed up existing config: %s\n' "$target.ar-os-v0.5.1.1-backup"
    fi
}

install -d /usr/local/bin /etc/xdg/tint2 /usr/share/applications /usr/share/backgrounds/ar-os /etc/xdg/openbox
for app in ar-os ar-os-session ar-os-menu ar-os-files ar-os-memory ar-os-app-shop ar-os-task-manager ar-os-clock ar-os-desktop ar-os-calculator; do
    if [ -f "$script_dir/$app" ]; then install -m 0755 "$script_dir/$app" "/usr/local/bin/$app"; fi
done

backup_existing /etc/xdg/tint2/ar-os.tint2rc
backup_existing /etc/xdg/openbox/autostart
backup_existing /etc/motd
backup_existing /etc/hostname
install -m 0644 "$script_dir/../config/tint2rc" /etc/xdg/tint2/ar-os.tint2rc
install -m 0644 "$script_dir/../config/ar-os-wallpaper.svg" /usr/share/backgrounds/ar-os/ar-os-v0.5.1.1.svg

write_desktop() {
    filename=$1 title=$2 comment=$3 command=$4 icon=$5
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
write_desktop ar-os-menu 'AR-OS Applications' 'Open the AR-OS application launcher' ar-os-menu applications-system
write_desktop ar-os-files 'Files' 'Browse files and folders' ar-os-files system-file-manager
write_desktop ar-os-terminal 'Terminal' 'Open a command-line terminal' xterm utilities-terminal
write_desktop ar-os-app-shop 'App Shop' 'Browser and web applications' ar-os-app-shop applications-internet
write_desktop ar-os-task-manager 'Task Manager' 'Inspect memory and running processes' ar-os-task-manager utilities-system-monitor
write_desktop ar-os-calculator 'Calculator' 'Desktop calculator' ar-os-calculator accessories-calculator

cat > /etc/xdg/openbox/autostart <<'AUTOSTART'
#!/bin/sh
feh --bg-fill /usr/share/backgrounds/ar-os/ar-os-v0.5.1.1.svg 2>/dev/null || \
  xsetroot -solid '#0f89c7' &
/usr/local/bin/ar-os-desktop 2>/dev/null || true
exec tint2 -c /etc/xdg/tint2/ar-os.tint2rc
AUTOSTART
chmod 0755 /etc/xdg/openbox/autostart

printf '%s\n' 'ar-os-v0.5.1.1' > /etc/hostname
if command -v hostname >/dev/null 2>&1; then hostname ar-os-v0.5.1.1; fi
cat > /etc/motd <<'MOTD'
Welcome to AR-OS v0.5.1.1 (Alpine Linux)
Log in as a regular user and run startx to start the desktop.
MOTD
printf '%s\n' 'AR-OS v0.5.1.1 desktop configured. No disk or account changes were made.'
