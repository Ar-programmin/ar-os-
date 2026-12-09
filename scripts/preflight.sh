#!/bin/sh
# Informational checks only; this script never alters disks or system settings.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run preflight as root (for example: doas sh scripts/preflight.sh)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.5.1 configuration requires an installed Alpine system." >&2
    exit 1
fi
command -v df >/dev/null 2>&1 || { echo "df is required to inspect disk space." >&2; exit 1; }

printf '%s\n' 'AR-OS v0.5.1 installation preflight'
printf 'Alpine: '; cat /etc/alpine-release
printf '\nRoot filesystem space:\n'
df -h /
printf '\nMemory at preflight time:\n'
if [ -r /proc/meminfo ]; then
    awk '/^(MemTotal|MemAvailable):/ { printf "%-14s %.0f MiB\n", $1, $2/1024 }' /proc/meminfo
fi
printf '\nThis setup installs packages and desktop configuration only.\n'
printf '%s\n' 'It does not partition or format disks, create users, or change passwords.'
