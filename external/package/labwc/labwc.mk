################################################################################
#
# labwc
#
################################################################################

# Matches wlroots 0.20.x shipped in Buildroot 2026.11.
# If building against an older Buildroot with wlroots 0.19.x, use 0.9.x instead.
LABWC_VERSION = 0.20.4
LABWC_SITE = $(call github,labwc,labwc,$(LABWC_VERSION))
LABWC_LICENSE = GPL-2.0-only
LABWC_LICENSE_FILES = LICENSE
LABWC_DEPENDENCIES = \
	host-pkgconf \
	cairo \
	libglib2 \
	libpng \
	librsvg \
	libxkbcommon \
	libxml2 \
	pango \
	pixman \
	wayland \
	wayland-protocols \
	wlroots

LABWC_CONF_OPTS = \
	-Dman-pages=disabled \
	-Dnls=disabled \
	-Dtest=disabled \
	-Dicon=enabled

ifeq ($(BR2_PACKAGE_XSERVER_XWAYLAND),y)
LABWC_DEPENDENCIES += libxcb xserver_xwayland
LABWC_CONF_OPTS += -Dxwayland=enabled
else
LABWC_CONF_OPTS += -Dxwayland=disabled
endif

ifeq ($(BR2_PACKAGE_LIBSFDO),y)
LABWC_DEPENDENCIES += libsfdo
LABWC_CONF_OPTS += -Dlibsfdo=enabled
else
LABWC_CONF_OPTS += -Dlibsfdo=disabled
endif

$(eval $(meson-package))
