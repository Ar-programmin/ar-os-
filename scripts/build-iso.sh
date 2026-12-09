#!/bin/sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "build-iso.sh must run as root on an Alpine Linux host." >&2
    exit 1
fi
if [ ! -r /etc/alpine-release ]; then
    echo "AR-OS ISO builds require an Alpine Linux host." >&2
    exit 1
fi
for command in mkimage git sha256sum; do
    command -v "$command" >/dev/null 2>&1 || { echo "Missing required command: $command" >&2; exit 1; }
done

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
output="$root/dist"
work="$root/.build"
mkdir -p "$output" "$work"
rm -rf "$work/iso" "$work/overlay"
mkdir -p "$work/iso" "$work/overlay"
cp -a "$root/scripts" "$work/overlay/scripts"
cp -a "$root/config" "$work/overlay/config"
mkdir -p "$work/overlay/etc/profile.d"
cat > "$work/overlay/etc/profile.d/ar-os.sh" <<'EOF'
export AR_OS_VERSION='v0.5.1'
EOF

iso="$output/ar-os-v0.5.1-x86_64.iso"
rm -f "$iso" "$iso.sha256"
cd "$root"
mkimage \
    -n "AR-OS-v0.5.1-x86_64" \
    -c "$root/build/ar-os.profile" \
    -a x86_64 \
    -o iso \
    -r v3.20 \
    -w "$work" \
    -o "$iso"

sh "$root/scripts/validate-iso.sh" "$iso"
sha256sum "$iso" > "$iso.sha256"
printf 'Built: %s\nChecksum: %s\n' "$iso" "$iso.sha256"
