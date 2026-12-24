#!/bin/sh
set -eu

TARGET_DIR="$1"

# Gerekli dizinleri oluştur
mkdir -p \
  "${TARGET_DIR}/mnt" \
  "${TARGET_DIR}/media" \
  "${TARGET_DIR}/var/log" \
  "${TARGET_DIR}/etc/profile.d"

# Betiklere çalıştırma izni ver
chmod +x "${TARGET_DIR}/etc/init.d/S99catloaf-live" 2>/dev/null || true
chmod +x "${TARGET_DIR}/root/.xinitrc" 2>/dev/null || true
chmod +x "${TARGET_DIR}/root/.config/openbox/autostart" 2>/dev/null || true
chmod +x "${TARGET_DIR}/etc/profile.d/catloaf-locale.sh" 2>/dev/null || true

# Saat dilimini İstanbul olarak ayarla (tzdata varsa)
if [ -f "${TARGET_DIR}/usr/share/zoneinfo/Europe/Istanbul" ]; then
  ln -sf /usr/share/zoneinfo/Europe/Istanbul "${TARGET_DIR}/etc/localtime"
fi

exit 0
