#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ] || { echo "Run as root." >&2; exit 1; }
[ -r /etc/alpine-release ] && command -v apk >/dev/null 2>&1 || { echo "Alpine Linux is required." >&2; exit 1; }

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
package_file="$script_dir/../config/packages.txt"
[ -r "$package_file" ] || { echo "Missing $package_file" >&2; exit 1; }
packages=$(awk 'NF && $1 !~ /^#/ { printf "%s ", $1 }' "$package_file")
[ -n "$packages" ] || { echo "Package manifest is empty." >&2; exit 1; }
# shellcheck disable=SC2086
apk add --no-cache $packages

backup_existing() {
    target=$1
    backup="$target.ar-os-v0.6.1-backup"
    if [ -e "$target" ] && [ ! -e "$backup" ]; then
        cp -a "$target" "$backup"
        printf 'Saved previous configuration: %s\n' "$backup"
    fi
}

install -d /usr/local/bin /etc/xdg/tint2 /etc/xdg/openbox /etc/xdg/ar-os /usr/share/applications /usr/share/backgrounds/ar-os
for app in ar-os ar-os-session ar-os-start ar-os-session-menu ar-os-menu ar-os-files ar-os-memory ar-os-app-shop ar-os-task-manager ar-os-clock ar-os-desktop ar-os-calculator ar-os-wallpaper; do
    [ ! -f "$script_dir/$app" ] || install -m 0755 "$script_dir/$app" "/usr/local/bin/$app"
done

backup_existing /etc/xdg/tint2/ar-os.tint2rc
backup_existing /etc/xdg/openbox/autostart
backup_existing /etc/motd
backup_existing /etc/hostname
install -m 0644 "$script_dir/../config/tint2rc" /etc/xdg/tint2/ar-os.tint2rc
install -m 0644 "$script_dir/../config/ar-os-wallpaper.svg" /usr/share/backgrounds/ar-os/ar-os-v0.6.1.svg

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
write_desktop ar-os-start 'AR-OS Start' 'Open the AR-OS Start menu' ar-os-start system-search
write_desktop ar-os-files 'Files' 'Browse files and folders' ar-os-files system-file-manager
write_desktop ar-os-task-manager 'Task Manager' 'Inspect processes and memory' ar-os-task-manager utilities-system-monitor
write_desktop ar-os-calculator 'Calculator' 'Open Galculator' ar-os-calculator accessories-calculator
write_desktop ar-os-terminal 'Terminal' 'Open a terminal' xterm utilities-terminal
write_desktop ar-os-app-shop 'App Shop' 'Open web applications' ar-os-app-shop applications-internet

cat > /etc/xdg/openbox/autostart <<'AUTOSTART'
#!/bin/sh
/usr/local/bin/ar-os-wallpaper >/dev/null 2>&1 || true
/usr/local/bin/ar-os-desktop >/dev/null 2>&1 || true
exec tint2 -c /etc/xdg/tint2/ar-os.tint2rc
AUTOSTART
chmod 0755 /etc/xdg/openbox/autostart

cat > /etc/xdg/ar-os/conky.conf <<'EOF'
conky.config = {
    alignment = 'top_right', gap_x = 28, gap_y = 58,
    own_window = true, own_window_type = 'desktop',
    own_window_transparent = true, own_window_argb_visual = true,
    double_buffer = true, update_interval = 2,
    use_xft = true, font = 'DejaVu Sans:size=10', default_color = 'ffffff'
}
conky.text = [[
${font DejaVu Sans:size=24}${time %H:%M}${font}
${time %A, %d %B %Y}
RAM $mem / $memmax
CPU ${cpu}%
]]
EOF

printf '%s\n' 'ar-os-v0.6.1' > /etc/hostname
if command -v hostname >/dev/null 2>&1; then hostname ar-os-v0.6.1; fi
cat > /etc/motd <<'MOTD'
Welcome to AR-OS v0.6.1 Lite (Alpine Linux)
Log in as a regular user and run startx.
MOTD
printf '%s\n' 'AR-OS v0.6.1 Lite configured.'
printf '%s\n' 'The bundled wallpaper is installed locally with PNG conversion and blue fallback.'
