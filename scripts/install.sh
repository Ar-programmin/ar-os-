#!/bin/sh
# Guided, non-destructive AR-OS configuration on an existing Alpine system.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: doas sh scripts/install.sh (or log in as root first)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "This configures an existing Alpine Linux installation; it cannot install Alpine onto a disk." >&2
    echo "Install Alpine and complete setup-alpine first." >&2
    exit 1
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

cat <<'NOTICE'
AR-OS v0.5.1 guided setup

This will install packages from your configured Alpine repositories and
write AR-OS desktop configuration. It will NOT partition, format, or erase
a disk, create accounts, or change passwords.

Ensure you have a backup and a working network connection.
NOTICE

if [ ! -r /dev/tty ]; then
    echo "Interactive confirmation requires a terminal. Run this script from a console." >&2
    exit 1
fi
printf 'Continue with AR-OS setup? [y/N] '
IFS= read -r answer </dev/tty
case "$answer" in
    y|Y|yes|YES) ;;
    *) echo "Setup cancelled; no changes made."; exit 0 ;;
esac

sh "$script_dir/preflight.sh"
sh "$script_dir/configure.sh"

cat <<'DONE'
AR-OS v0.5.1 setup is complete.

Next:
  1. Log out of the root account.
  2. Log in as your regular Alpine user on a local console.
  3. Run: startx

If you have not created a regular user yet, use Alpine's documented
user-management tools. This script never creates accounts or passwords.
DONE
