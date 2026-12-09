#!/bin/sh
# AR-OS v0.4.1 install entry point for an existing Alpine Linux system.
# Run from the repository checkout as root; does not partition or format disks.
set -eu
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
sh "$script_dir/preflight.sh"
exec sh "$script_dir/configure.sh"
