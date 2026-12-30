#!/usr/bin/env bash
set -euo pipefail

# Convenience wrapper for Buildroot / Linux menuconfig
# Usage:
#   ./scripts/menuconfig.sh           # Buildroot menuconfig
#   ./scripts/menuconfig.sh linux     # Kernel menuconfig
#   ./scripts/menuconfig.sh save      # Save current changes back to defconfig

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BR_VERSION="${BR_VERSION:-2026.11}"
BR_DIR="${ROOT_DIR}/build/buildroot-${BR_VERSION}"
OUT_DIR="${ROOT_DIR}/output"
EXT_DIR="${ROOT_DIR}/external"

if [ ! -d "${BR_DIR}" ]; then
    echo "[sara] Buildroot not found at ${BR_DIR}. Run ./scripts/build.sh first." >&2
    exit 1
fi

case "${1:-br}" in
    br|buildroot)
        make -C "${BR_DIR}" O="${OUT_DIR}" BR2_EXTERNAL="${EXT_DIR}" menuconfig
        ;;
    linux|kernel)
        make -C "${BR_DIR}" O="${OUT_DIR}" BR2_EXTERNAL="${EXT_DIR}" linux-menuconfig
        ;;
    save)
        make -C "${BR_DIR}" O="${OUT_DIR}" BR2_EXTERNAL="${EXT_DIR}" \
            savedefconfig BR2_DEFCONFIG="${EXT_DIR}/configs/sara_x86_64_defconfig"
        echo "[sara] Saved defconfig to external/configs/sara_x86_64_defconfig"
        ;;
    *)
        echo "Usage: $0 [buildroot|linux|save]" >&2
        exit 1
        ;;
esac
