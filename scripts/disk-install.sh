# AR-OS v0.4.1.1 disk install helper.
# Safety rule: never invoke this script automatically in a live ISO.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root on the AR-OS live system." >&2
    exit 1
fi

if [ ! -r /etc/alpine-release ]; then
    echo "This installer requires Alpine Linux." >&2
    exit 1
fi

cat <<'NOTICE'
AR-OS v0.4.1.1 disk installer

This helper deliberately does not erase a disk or start setup-disk.
Alpine's interactive installer is safer and allows you to review the disk selection.

Next steps:
  1. Run setup-alpine
  2. Choose the disk to install to
  3. Reboot into the installed system
  4. Run: sh /mnt/ar-os/scripts/install.sh
NOTICE
