#!/usr/bin/env bash
set -euo pipefail

PROJECT="$HOME/OS-Project"
WORK="$PROJECT/cubic-project"
DISK="$WORK/custom-disk"
OUTPUT="$PROJECT/output/cybernest-os-0.1-recovery.iso"

echo "=== CyberNest OS v0.1 Recovery Builder ==="

cd "$WORK"

if pgrep -x mksquashfs >/dev/null || pgrep -x xorriso >/dev/null; then
    echo "ERROR: Another build process is running."
    exit 1
fi

test -s boot-mbr.img
test -s boot-efi.img
test -s "$DISK/boot/grub/i386-pc/eltorito.img"
test -s "$DISK/casper/minimal.squashfs"
test -s "$DISK/casper/minimal.standard.live.squashfs"

if [[ -e "$OUTPUT" ]]; then
    echo "ERROR: Output ISO already exists."
    exit 1
fi

echo "=== Checking internal checksums ==="
(cd "$DISK" && md5sum -c --quiet md5sum.txt)

echo "=== Checking available storage ==="
df -h "$PROJECT"

echo "=== Generating recovery ISO ==="

xorriso -as mkisofs \
    -r -J -joliet-long \
    -V "CyberNest OS 0.1 amd64" \
    -o "$OUTPUT" \
    --grub2-mbr boot-mbr.img \
    --protective-msdos-label \
    -partition_cyl_align off \
    -partition_offset 16 \
    --mbr-force-bootable \
    -append_partition 2 28732ac11ff8d211ba4b00a0c93ec93b boot-efi.img \
    -appended_part_as_gpt \
    -iso_mbr_part_type a2a0d0ebe5b9334487c068b6b72699c7 \
    -c /boot.catalog \
    -b /boot/grub/i386-pc/eltorito.img \
    -no-emul-boot \
    -boot-load-size 4 \
    -boot-info-table \
    --grub2-boot-info \
    -eltorito-alt-boot \
    -e '--interval:appended_partition_2:all::' \
    -no-emul-boot \
    -boot-load-size 10160 \
    "$DISK"

echo "=== ISO generation completed ==="
ls -lh "$OUTPUT"
echo "ISO still requires integrity and boot testing."
