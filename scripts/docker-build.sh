#!/usr/bin/env bash
set -euo pipefail

# Build SaraOS inside a clean Debian bookworm container
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IMAGE_NAME="sara-os-builder:bookworm"

docker build -t "${IMAGE_NAME}" -f "${ROOT_DIR}/scripts/Dockerfile" "${ROOT_DIR}/scripts"

docker run --rm -it \
    -u "$(id -u):$(id -g)" \
    -v "${ROOT_DIR}:/workspace" \
    -w /workspace \
    "${IMAGE_NAME}" \
    ./scripts/build.sh
