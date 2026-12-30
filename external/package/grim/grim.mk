################################################################################
#
# grim
#
################################################################################

GRIM_VERSION = 1.5.0
GRIM_SITE = https://gitlab.freedesktop.org/emersion/grim/-/archive/v$(GRIM_VERSION)
GRIM_SOURCE = grim-v$(GRIM_VERSION).tar.gz
GRIM_LICENSE = MIT
GRIM_LICENSE_FILES = LICENSE
GRIM_DEPENDENCIES = \
	host-pkgconf \
	cairo \
	pixman \
	wayland \
	wayland-protocols

GRIM_CONF_OPTS = -Dman-pages=disabled

$(eval $(meson-package))
