#!/bin/sh
# Check that the installer can run on an installed Alpine system.
# This check is informational and does not alter disks or system settings.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run preflight as root (for example: doas sh scripts/preflight.sh)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.4.1 requires an installed Alpine Linux system." >&2
    exit 1
fi
if ! command -v df >/dev/null 2>&1; then
    echo "df is required to inspect available disk space." >&2
    exit 1
fi

printf '%s\n' 'AR-OS v0.4.1 installation preflight'
printf 'Alpine: '; cat /etc/alpine-release
printf '\nRoot filesystem space:\n'
df -h /
printf '\nMemory at preflight time:\n'
if [ -r /proc/meminfo ]; then
    awk '/^(MemTotal|MemAvailable):/ { printf "%-14s %.0f MiB\n", $1, $2/1024 }' /proc/meminfo
fi
printf '\n'
echo 'Targets: idle RAM about 1126 MiB; configured disk goal about 2–2.5 GB.'
echo 'These are estimates, not limits. Chromium is excluded from the base install.'
echo 'No disk will be partitioned or formatted by the AR-OS scripts.'
