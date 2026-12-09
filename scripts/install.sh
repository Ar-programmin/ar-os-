#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$script_dir/.." && pwd)

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: sh scripts/install.sh" >&2
    exit 1
fi

sh "$script_dir/preflight.sh"
sh "$script_dir/configure.sh"

cat > /etc/motd <<'EOF'
Welcome to AR-OS v0.4.1.1 (Alpine Linux)
Run ar-os to start the desktop.
EOF
printf 'AR-OS v0.4.1.1 installation complete. Run ar-os after login.\n'
