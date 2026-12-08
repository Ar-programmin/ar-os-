#!/bin/sh
# Configure an installed Alpine Linux system as AR-OS. This script does not
# modify partitions, format disks, or disable services.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run this script as root (for example: doas sh scripts/configure.sh)." >&2
    exit 1
fi

if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.2 configuration requires an installed Alpine Linux system." >&2
    exit 1
fi

apk add --no-cache dialog
install -d /usr/local/bin
install -m 0755 "$(dirname "$0")/ar-os" /usr/local/bin/ar-os
install -m 0755 "$(dirname "$0")/ar-os-files" /usr/local/bin/ar-os-files
install -m 0755 "$(dirname "$0")/ar-os-memory" /usr/local/bin/ar-os-memory
printf '%s\n' 'ar-os' > /etc/hostname

if command -v hostname >/dev/null 2>&1; then
    hostname ar-os
fi

cat > /etc/motd <<'MOTD'
Welcome to AR-OS v0.2 (Alpine Linux)
Type ar-os for the simple interface, or ar-os-memory to check RAM.
MOTD

printf '%s\n' 'AR-OS v0.2 configured. Log in as a regular user and run ar-os.'
