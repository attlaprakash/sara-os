################################################################################
#
# mako-notify
#
################################################################################

MAKO_NOTIFY_VERSION = 1.10.0
MAKO_NOTIFY_SITE = $(call github,emersion,mako,v$(MAKO_NOTIFY_VERSION))
MAKO_NOTIFY_LICENSE = MIT
MAKO_NOTIFY_LICENSE_FILES = LICENSE
MAKO_NOTIFY_DEPENDENCIES = \
	host-pkgconf \
	cairo \
	gdk-pixbuf \
	pango \
	systemd \
	wayland \
	wayland-protocols

MAKO_NOTIFY_CONF_OPTS = \
	-Dsd-bus-provider=libsystemd \
	-Dman-pages=disabled \
	-Dicons=enabled \
	-Dzsh-completions=false \
	-Dfish-completions=false \
	-Dbash-completions=false

$(eval $(meson-package))
