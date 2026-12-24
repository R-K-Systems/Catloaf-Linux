#!/bin/sh
set -eu

# CatloafLinux - BIOS + UEFI Hibrit Bootable ISO Üretim Betiği
# Kullanım: ./board/catloaf/make-iso.sh <images_dir> <output_iso>

IMAGES_DIR="${1:-output/images}"
OUTPUT_ISO="${2:-catloaf-linux-v0.1-x86_64.iso}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
GRUB_CFG="${SCRIPT_DIR}/grub/grub.cfg"

BZIMAGE="${IMAGES_DIR}/bzImage"
ROOTFS_CPIO="${IMAGES_DIR}/rootfs.cpio.gz"

if [ ! -f "$BZIMAGE" ]; then
  echo "HATA: Kernel bulunamadi: $BZIMAGE" >&2
  exit 1
fi

if [ ! -f "$ROOTFS_CPIO" ]; then
  echo "HATA: Initramfs bulunamadi: $ROOTFS_CPIO" >&2
  exit 1
fi

if [ ! -f "$GRUB_CFG" ]; then
  echo "HATA: GRUB yapilandirmasi bulunamadi: $GRUB_CFG" >&2
  exit 1
fi

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

ISO_ROOT="${WORK_DIR}/iso"
mkdir -p "${ISO_ROOT}/boot/grub"

cp "$BZIMAGE" "${ISO_ROOT}/boot/bzImage"
cp "$ROOTFS_CPIO" "${ISO_ROOT}/boot/rootfs.cpio.gz"
cp "$GRUB_CFG" "${ISO_ROOT}/boot/grub/grub.cfg"

echo "Hibrit ISO olusturuluyor: ${OUTPUT_ISO}"
grub-mkrescue \
  -o "$OUTPUT_ISO" \
  "$ISO_ROOT" \
  -- -volid "CATLOAF_RESCUE"

echo "Tamamlandi!"
ls -lh "$OUTPUT_ISO"
