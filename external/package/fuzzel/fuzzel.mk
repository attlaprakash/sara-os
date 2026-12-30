################################################################################
#
# fuzzel
#
################################################################################

FUZZEL_VERSION = 1.15.1
FUZZEL_SITE = https://codeberg.org/dnkl/fuzzel/archive
FUZZEL_SOURCE = $(FUZZEL_VERSION).tar.gz
FUZZEL_LICENSE = MIT
FUZZEL_LICENSE_FILES = LICENSE
FUZZEL_DEPENDENCIES = \
	host-pkgconf \
	cairo \
	fcft \
	libpng \
	libxkbcommon \
	pixman \
	tllist \
	wayland \
	wayland-protocols

FUZZEL_CONF_OPTS = \
	-Denable-cairo=enabled \
	-Dpng-backend=libpng \
	-Dman-pages=disabled

ifeq ($(BR2_PACKAGE_LIBRSVG),y)
FUZZEL_DEPENDENCIES += librsvg
FUZZEL_CONF_OPTS += -Dsvg-backend=librsvg
else
FUZZEL_CONF_OPTS += -Dsvg-backend=none
endif

$(eval $(meson-package))
