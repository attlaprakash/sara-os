# Shell profile hook to auto-launch labwc on tty1 login
if [ -z "${WAYLAND_DISPLAY:-}" ] && [ "$(tty 2>/dev/null)" = "/dev/tty1" ] && [ "$(id -u)" -ne 0 ]; then
    exec /etc/labwc-session.sh
fi
