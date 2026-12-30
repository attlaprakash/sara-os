#!/usr/bin/env bash
set -euo pipefail

IMAGES_DIR="${BINARIES_DIR:-$1}"
ISO_SRC="${IMAGES_DIR}/rootfs.iso9660"
ISO_DST="${IMAGES_DIR}/sara-os-x86_64.iso"

if [ -f "${ISO_SRC}" ]; then
    cp -f "${ISO_SRC}" "${ISO_DST}"
    (cd "${IMAGES_DIR}" && sha256sum "sara-os-x86_64.iso" > "sara-os-x86_64.iso.sha256")
    ISO_SIZE="$(du -h "${ISO_DST}" | awk '{print $1}')"
    echo "================================================================"
    echo " SaraOS ISO ready: ${ISO_DST} (${ISO_SIZE})"
    echo " SHA-256: $(cat "${ISO_DST}.sha256")"
    echo "================================================================"
else
    echo "[sara post-image] WARNING: ${ISO_SRC} not found." >&2
fi
