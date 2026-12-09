#!/bin/sh
# AR-OS v0.6 basic preflight; informational only.
set -eu
[ "$(id -u)" -eq 0 ] || { echo "Run preflight as root." >&2; exit 1; }
[ -r /etc/alpine-release ] && command -v apk >/dev/null 2>&1 || { echo "AR-OS needs an installed Alpine system." >&2; exit 1; }
command -v df >/dev/null 2>&1 || { echo "df is required." >&2; exit 1; }
printf 'AR-OS v0.6 preflight\nAlpine: '
cat /etc/alpine-release
printf 'Architecture: '
apk --print-arch
printf '\nRoot filesystem space:\n'
df -h /
printf '\nMemory:\n'
awk '/^(MemTotal|MemAvailable):/ { printf "%-14s %.0f MiB\n", $1, $2/1024 }' /proc/meminfo 2>/dev/null || true
printf '\nThis check is read-only. Setup does not partition or format disks.\n'
