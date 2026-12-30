#!/usr/bin/env bash
set -euo pipefail

# SaraOS Buildroot ISO builder
# Usage: ./scripts/build.sh [clean]

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BR_VERSION="${BR_VERSION:-2026.11}"
BR_DIR="${ROOT_DIR}/build/buildroot-${BR_VERSION}"
BR_TARBALL="buildroot-${BR_VERSION}.tar.xz"
BR_URL="https://buildroot.org/downloads/${BR_TARBALL}"
OUT_DIR="${ROOT_DIR}/output"
DL_DIR="${ROOT_DIR}/dl"
EXT_DIR="${ROOT_DIR}/external"

if [ "${1:-}" = "clean" ]; then
    echo "[sara] Removing output directory..."
    rm -rf "${OUT_DIR}"
    exit 0
fi

# Guard against spaces in PATH on WSL2/Linux (Buildroot rejects them)
case "${ROOT_DIR}" in
    *" "*)
        echo "[sara] ERROR: Repository path contains spaces: ${ROOT_DIR}" >&2
        echo "Move it to a path without spaces (e.g. ~/sara-os inside WSL2)." >&2
        exit 1
        ;;
esac

mkdir -p "${ROOT_DIR}/build" "${OUT_DIR}" "${DL_DIR}"

# 1. Download & extract Buildroot if not present
if [ ! -d "${BR_DIR}" ]; then
    echo "[sara] Downloading Buildroot ${BR_VERSION}..."
    curl -fsSL "${BR_URL}" -o "${ROOT_DIR}/build/${BR_TARBALL}"
    echo "[sara] Extracting Buildroot ${BR_VERSION}..."
    tar -xf "${ROOT_DIR}/build/${BR_TARBALL}" -C "${ROOT_DIR}/build"
fi

# 2. Ensure executable bits on overlay scripts (in case cloned from Windows)
chmod +x \
    "${EXT_DIR}/board/sara/post-build.sh" \
    "${EXT_DIR}/board/sara/post-image.sh" \
    "${EXT_DIR}/board/sara/rootfs_overlay/etc/labwc-session.sh" \
    "${EXT_DIR}/board/sara/rootfs_overlay/usr/local/bin/"sara-*

# 3. Configure Buildroot out-of-tree using our BR2_EXTERNAL
echo "[sara] Applying sara_x86_64_defconfig..."
make -C "${BR_DIR}" \
    O="${OUT_DIR}" \
    BR2_EXTERNAL="${EXT_DIR}" \
    BR2_DL_DIR="${DL_DIR}" \
    sara_x86_64_defconfig

# Resolve any minor symbol changes cleanly across Buildroot point releases
make -C "${BR_DIR}" \
    O="${OUT_DIR}" \
    BR2_EXTERNAL="${EXT_DIR}" \
    BR2_DL_DIR="${DL_DIR}" \
    olddefconfig

# 4. Build the full OS + kernel + hybrid bootable ISO
JOBS="$(nproc)"
echo "[sara] Starting build with ${JOBS} jobs (first build may take 30-90 min)..."
make -C "${BR_DIR}" \
    O="${OUT_DIR}" \
    BR2_EXTERNAL="${EXT_DIR}" \
    BR2_DL_DIR="${DL_DIR}" \
    -j"${JOBS}"

echo ""
echo "[sara] Build complete!"
echo "  ISO:  ${OUT_DIR}/images/sara-os-x86_64.iso"
echo "  Test: ./scripts/run-qemu.sh"
