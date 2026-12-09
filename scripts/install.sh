#!/bin/sh
# Guided, non-destructive AR-OS configuration on an existing Alpine system.
set -eu

usage() {
    echo "Usage: sh scripts/install.sh [--check-only] [--yes]"
    echo "  --check-only  Run prerequisite checks without installing anything"
    echo "  --yes         Skip the prompt (still does not modify disks or accounts)"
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
    echo "Run as root: doas sh scripts/install.sh (or log in as root first)." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ] || ! command -v apk >/dev/null 2>&1; then
    echo "This configures an existing Alpine Linux installation; it cannot install Alpine onto a disk." >&2
    echo "Install Alpine and complete setup-alpine first." >&2
    exit 1
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
sh "$script_dir/preflight.sh"
if [ "$check_only" -eq 1 ]; then
    echo "Checks complete. No packages or configuration were changed."
    exit 0
fi

cat <<'NOTICE'
AR-OS v0.5.1.1 guided setup

This installs AR-OS packages and desktop settings on this existing Alpine
installation. It does NOT install Alpine, erase/partition/format disks,
create accounts, or change passwords. Existing AR-OS configuration files
will be backed up before they are replaced.

Back up important data and ensure networking and Alpine repositories work.
NOTICE

if [ "$yes" -ne 1 ]; then
    if [ ! -r /dev/tty ]; then
        echo "Interactive confirmation requires a terminal. Run from a console or use --yes." >&2
        exit 1
    fi
    printf 'Continue with AR-OS setup? [y/N] '
    IFS= read -r answer </dev/tty
    case "$answer" in
        y|Y|yes|YES) ;;
        *) echo "Setup cancelled; no changes made."; exit 0 ;;
    esac
fi

sh "$script_dir/configure.sh"
cat <<'DONE'
AR-OS v0.5.1.1 desktop setup is complete.

Next:
  1. Log out of the root account.
  2. Log in as your regular Alpine user on a local console.
  3. Run: startx

If Alpine is not installed yet, use Alpine's official installation
instructions and setup-alpine first. AR-OS setup will not partition disks.
DONE
