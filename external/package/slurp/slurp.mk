################################################################################
#
# slurp
#
################################################################################

SLURP_VERSION = 1.5.0
SLURP_SITE = $(call github,emersion,slurp,v$(SLURP_VERSION))
SLURP_LICENSE = MIT
SLURP_LICENSE_FILES = LICENSE
SLURP_DEPENDENCIES = \
	host-pkgconf \
	cairo \
	libxkbcommon \
	wayland \
	wayland-protocols

SLURP_CONF_OPTS = -Dman-pages=disabled

$(eval $(meson-package))
