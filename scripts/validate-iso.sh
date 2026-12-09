#!/bin/sh
set -eu

iso=${1:-}
if [ -z "$iso" ] || [ ! -f "$iso" ]; then
    echo "Usage: sh scripts/validate-iso.sh /path/to/image.iso" >&2
    exit 1
fi

if command -v file >/dev/null 2>&1; then
    file "$iso"
fi
if command -v isoinfo >/dev/null 2>&1; then
    isoinfo -d -i "$iso" >/dev/null
fi
printf 'ISO size: '
ls -lh "$iso" | awk '{print $5}'
printf 'SHA256: '
sha256sum "$iso" | awk '{print $1}'
