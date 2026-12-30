#!/usr/bin/env bash
set -euo pipefail

# Launch SaraOS ISO in QEMU
# Usage:
#   ./scripts/run-qemu.sh            # BIOS boot, 2 GB RAM, VirtIO-GPU
#   ./scripts/run-qemu.sh uefi       # UEFI boot (requires OVMF)
#   ISO=/path/to.iso RAM=4G ./scripts/run-qemu.sh

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ISO="${ISO:-${ROOT_DIR}/output/images/sara-os-x86_64.iso}"
RAM="${RAM:-2G}"
CPUS="${CPUS:-4}"
MODE="${1:-bios}"

if [ ! -f "${ISO}" ]; then
    echo "[sara] ISO not found: ${ISO}" >&2
    echo "Build it first with ./scripts/build.sh or download from GitHub Actions." >&2
    exit 1
fi

ACCEL_ARGS=()
if [ -r /dev/kvm ] && [ -w /dev/kvm ]; then
    ACCEL_ARGS=(-enable-kvm -cpu host)
else
    ACCEL_ARGS=(-cpu qemu64)
fi

FIRMWARE_ARGS=()
if [ "${MODE}" = "uefi" ]; then
    OVMF=""
    for candidate in \
        /usr/share/OVMF/OVMF_CODE.fd \
        /usr/share/OVMF/OVMF_CODE_4M.fd \
        /usr/share/edk2/ovmf/OVMF_CODE.fd \
        /usr/share/ovmf/OVMF.fd; do
        if [ -f "${candidate}" ]; then
            OVMF="${candidate}"
            break
        fi
    done
    if [ -z "${OVMF}" ]; then
        echo "[sara] OVMF firmware not found. Install 'ovmf' package." >&2
        exit 1
    fi
    FIRMWARE_ARGS=(-bios "${OVMF}")
fi

echo "[sara] Booting ${ISO} (${MODE}, RAM=${RAM}, CPUs=${CPUS})..."
exec qemu-system-x86_64 \
    "${ACCEL_ARGS[@]}" \
    "${FIRMWARE_ARGS[@]}" \
    -m "${RAM}" \
    -smp "${CPUS}" \
    -cdrom "${ISO}" \
    -boot d \
    -vga virtio \
    -display default,show-cursor=on \
    -device qemu-xhci \
    -device usb-tablet \
    -nic user,model=virtio-net-pci \
    -audiodev pa,id=snd0 -device ich9-intel-hda -device hda-duplex,audiodev=snd0 \
    -serial mon:stdio
