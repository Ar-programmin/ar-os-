#!/bin/sh
set -eu
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: doas sh scripts/install.sh" >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS v0.6.1 requires an existing Alpine Linux installation." >&2
    exit 1
fi

check_only=0
yes=0
for arg in "$@"; do
    case "$arg" in
        --check-only) check_only=1 ;;
        --yes) yes=1 ;;
        -h|--help) echo 'Usage: sh scripts/install.sh [--check-only] [--yes]'; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; exit 2 ;;
    esac
done

sh "$script_dir/preflight.sh"
[ "$check_only" -eq 1 ] && { echo 'Preflight complete; no changes made.'; exit 0; }

cat <<'NOTICE'
AR-OS v0.6.1 Lite setup

This installs packages and desktop configuration on this Alpine system.
It does not partition, format, or erase disks and does not create accounts.
NOTICE
if [ "$yes" -ne 1 ]; then
    [ -r /dev/tty ] || { echo 'Use --yes for scripted setup or run from a terminal.' >&2; exit 1; }
    printf 'Continue? [y/N] '
    IFS= read -r answer </dev/tty
    case "$answer" in y|Y|yes|YES) ;; *) echo 'Cancelled; no changes made.'; exit 0 ;; esac
fi
sh "$script_dir/configure.sh"
echo 'AR-OS v0.6.1 Lite setup complete. Log in as a regular user and run startx.'
