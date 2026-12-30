#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="$1"

echo "[sara post-build] Configuring target rootfs at ${TARGET_DIR}..."

# 1. Seed /home/sara from /etc/skel so live user gets the full modern UI immediately
if [ -d "${TARGET_DIR}/etc/skel" ]; then
    mkdir -p "${TARGET_DIR}/home/sara"
    cp -a "${TARGET_DIR}/etc/skel/." "${TARGET_DIR}/home/sara/"
    mkdir -p "${TARGET_DIR}/home/sara/Desktop" \
             "${TARGET_DIR}/home/sara/Documents" \
             "${TARGET_DIR}/home/sara/Downloads" \
             "${TARGET_DIR}/home/sara/Music" \
             "${TARGET_DIR}/home/sara/Pictures/Screenshots" \
             "${TARGET_DIR}/home/sara/Videos"
fi

# 2. Ensure executable bits on scripts (permissions_table.txt handles target ownership/modes)
chmod 755 "${TARGET_DIR}/etc/labwc-session.sh" 2>/dev/null || true
chmod 755 "${TARGET_DIR}"/usr/local/bin/sara-* 2>/dev/null || true

# 3. Enable key systemd services cleanly via symlinks
mkdir -p "${TARGET_DIR}/etc/systemd/system/multi-user.target.wants"
mkdir -p "${TARGET_DIR}/etc/systemd/system/getty.target.wants"

if [ -f "${TARGET_DIR}/usr/lib/systemd/system/NetworkManager.service" ]; then
    ln -sf /usr/lib/systemd/system/NetworkManager.service \
        "${TARGET_DIR}/etc/systemd/system/multi-user.target.wants/NetworkManager.service"
fi

if [ -f "${TARGET_DIR}/etc/systemd/system/sara-zram.service" ]; then
    ln -sf /etc/systemd/system/sara-zram.service \
        "${TARGET_DIR}/etc/systemd/system/multi-user.target.wants/sara-zram.service"
fi

# Mask unneeded slow wait-online unit for fast boot
ln -sf /dev/null \
    "${TARGET_DIR}/etc/systemd/system/NetworkManager-wait-online.service"

# 4. Configure sudoers for wheel group (live session convenience)
if [ -d "${TARGET_DIR}/etc/sudoers.d" ]; then
    printf '%%wheel ALL=(ALL:ALL) NOPASSWD: ALL\n' > "${TARGET_DIR}/etc/sudoers.d/10-wheel-nopasswd"
    chmod 440 "${TARGET_DIR}/etc/sudoers.d/10-wheel-nopasswd"
fi

# 5. Add convenient XDG dirs & PAM config for swaylock
mkdir -p "${TARGET_DIR}/etc/pam.d"
if [ ! -f "${TARGET_DIR}/etc/pam.d/swaylock" ]; then
    cat > "${TARGET_DIR}/etc/pam.d/swaylock" <<'EOF'
auth include login
EOF
fi

# 6. Enable PipeWire / WirePlumber user services globally for all logins
mkdir -p "${TARGET_DIR}/etc/systemd/user/default.target.wants"
mkdir -p "${TARGET_DIR}/etc/systemd/user/sockets.target.wants"
for unit in pipewire.service wireplumber.service pipewire-pulse.service; do
    if [ -f "${TARGET_DIR}/usr/lib/systemd/user/${unit}" ]; then
        ln -sf "/usr/lib/systemd/user/${unit}" \
            "${TARGET_DIR}/etc/systemd/user/default.target.wants/${unit}"
    fi
done
for sock in pipewire.socket pipewire-pulse.socket; do
    if [ -f "${TARGET_DIR}/usr/lib/systemd/user/${sock}" ]; then
        ln -sf "/usr/lib/systemd/user/${sock}" \
            "${TARGET_DIR}/etc/systemd/user/sockets.target.wants/${sock}"
    fi
done

# 7. Ensure /etc/systemd/logind.conf stays responsive with minimal overhead
mkdir -p "${TARGET_DIR}/etc/systemd/logind.conf.d"
cat > "${TARGET_DIR}/etc/systemd/logind.conf.d/10-sara.conf" <<'EOF'
[Login]
HandlePowerKey=poweroff
HandleLidSwitch=suspend
IdleAction=ignore
EOF

# 8. Default timezone
ln -sf /usr/share/zoneinfo/UTC "${TARGET_DIR}/etc/localtime"

# 9. Stamp build date into /etc/os-release if desired
if [ -f "${TARGET_DIR}/etc/os-release" ]; then
    BUILD_DATE="$(date -u +%Y.%m.%d)"
    sed -i "s/@BUILD_DATE@/${BUILD_DATE}/g" "${TARGET_DIR}/etc/os-release"
fi

echo "[sara post-build] Done."
