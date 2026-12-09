#!/bin/sh
# Guided, non-destructive AR-OS v0.6 setup on an existing Alpine system.
set -eu

usage() {
    echo "Usage: sh scripts/install.sh [--check-only] [--yes]"
    echo "  --check-only  Check prerequisites without installing"
    echo "  --yes         Skip confirmation (still never changes disks/accounts)"
}
check_only=0
yes=0
for arg in "$@"; do
    case "$arg" in
        --check-only) check_only=1 ;;
        --yes) yes=1 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; usage >&2; exit 2 ;;
    esac
done

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root, for example: doas sh scripts/install.sh" >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "AR-OS setup configures an existing Alpine installation; it cannot install Alpine to a disk." >&2
    echo "Install Alpine and complete setup-alpine first." >&2
    exit 1
fi
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
sh "$script_dir/preflight.sh"
if [ "$check_only" -eq 1 ]; then
    echo "Preflight complete; no changes made."
    exit 0
fi

cat <<'NOTICE'
AR-OS v0.6 desktop setup
This installs Alpine packages and configures the graphical desktop.
It does not partition, format, or erase disks, create users, or change passwords.
Existing desktop settings are backed up before replacement.
NOTICE
if [ "$yes" -ne 1 ]; then
    [ -r /dev/tty ] || { echo "A terminal is required; use --yes for reviewed automation." >&2; exit 1; }
    printf 'Continue? [y/N] '
    IFS= read -r answer </dev/tty
    case "$answer" in y|Y|yes|YES) ;; *) echo "Cancelled; no changes made."; exit 0 ;; esac
fi
sh "$script_dir/configure.sh"
printf '\nAR-OS v0.6 setup complete. Log in as a regular user and run startx.\n'
