################################################################################
#
# libxfce4windowing
#
################################################################################

LIBXFCE4WINDOWING_VERSION_MAJOR = 4.20
LIBXFCE4WINDOWING_VERSION = $(LIBXFCE4WINDOWING_VERSION_MAJOR).7
LIBXFCE4WINDOWING_SITE = https://archive.xfce.org/src/xfce/libxfce4windowing/$(LIBXFCE4WINDOWING_VERSION_MAJOR)
LIBXFCE4WINDOWING_SOURCE = libxfce4windowing-$(LIBXFCE4WINDOWING_VERSION).tar.bz2
LIBXFCE4WINDOWING_LICENSE = LGPL-2.1-or-later
LIBXFCE4WINDOWING_LICENSE_FILES = COPYING
LIBXFCE4WINDOWING_INSTALL_STAGING = YES
LIBXFCE4WINDOWING_DEPENDENCIES = \
	host-pkgconf \
	libglib2 \
	libgtk3 \
	wayland \
	wayland-protocols

LIBXFCE4WINDOWING_CONF_OPTS = \
	--disable-gtk-doc \
	--disable-introspection \
	--disable-nls \
	--enable-wayland \
	--disable-x11

$(eval $(autotools-package))
