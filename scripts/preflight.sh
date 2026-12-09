#!/bin/sh
# Informational checks only; this script never alters disks or system settings.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run preflight as root (for example: doas sh scripts/preflight.sh)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.5.1.1 configuration requires an installed Alpine system." >&2
    exit 1
fi
command -v df >/dev/null 2>&1 || { echo "df is required to inspect disk space." >&2; exit 1; }

printf '%s\n' 'AR-OS v0.5.1.1 installation check'
printf 'Alpine release: '; cat /etc/alpine-release
printf 'Architecture: '; apk --print-arch
printf '\nRoot filesystem space:\n'
df -h /

available_kib=$(df -Pk / | awk 'END {print $4}')
if [ -n "$available_kib" ] && [ "$available_kib" -lt 1048576 ]; then
    echo 'Warning: less than 1 GiB is free on /. Package installation may fail for lack of space.'
fi
printf '\nMemory:\n'
if [ -r /proc/meminfo ]; then
    awk '/^(MemTotal|MemAvailable):/ { printf "%-14s %.0f MiB\n", $1, $2/1024 }' /proc/meminfo
fi
printf '\nRepository configuration:\n'
if [ -s /etc/apk/repositories ]; then
    awk '!/^[[:space:]]*#/ && NF { print "  " $0; found=1 } END { if (!found) print "  No active repositories found." }' /etc/apk/repositories
else
    echo '  /etc/apk/repositories is missing or empty. Configure Alpine repositories before installing.'
fi
printf '\nChecks only: no packages, disks, users, or settings were changed.\n'
printf '%s\n' 'Ensure network access and valid Alpine repositories before continuing.'
