#!/usr/bin/env bash
set -euo pipefail

# Core Wayland & toolkit environment for crisp, low-RAM desktop apps
export XDG_SESSION_TYPE=wayland
export XDG_SESSION_DESKTOP=labwc
export XDG_CURRENT_DESKTOP=labwc:wlroots
export GDK_BACKEND=wayland,x11
export QT_QPA_PLATFORM=wayland;xcb
export MOZ_ENABLE_WAYLAND=1
export SDL_VIDEODRIVER=wayland
export CLUTTER_BACKEND=wayland
export ELECTRON_OZONE_PLATFORM_HINT=auto

# Safe fallback if systemd-logind didn't already populate XDG_RUNTIME_DIR
if [ -z "${XDG_RUNTIME_DIR:-}" ]; then
    export XDG_RUNTIME_DIR="/run/user/$(id -u)"
fi

# Software renderer fallback automatically inside VMs without GPU acceleration
if ! ls /dev/dri/renderD* >/dev/null 2>&1; then
    export WLR_RENDERER_ALLOW_SOFTWARE=1
fi

# Ensure XDG user directories exist
mkdir -p "${HOME}/Pictures/Screenshots" "${HOME}/.config"

exec dbus-run-session -- labwc "$@"
