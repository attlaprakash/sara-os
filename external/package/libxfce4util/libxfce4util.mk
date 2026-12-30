################################################################################
#
# libxfce4util
#
################################################################################

LIBXFCE4UTIL_VERSION_MAJOR = 4.20
LIBXFCE4UTIL_VERSION = $(LIBXFCE4UTIL_VERSION_MAJOR).1
LIBXFCE4UTIL_SITE = https://archive.xfce.org/src/xfce/libxfce4util/$(LIBXFCE4UTIL_VERSION_MAJOR)
LIBXFCE4UTIL_SOURCE = libxfce4util-$(LIBXFCE4UTIL_VERSION).tar.bz2
LIBXFCE4UTIL_LICENSE = LGPL-2.0-or-later
LIBXFCE4UTIL_LICENSE_FILES = COPYING
LIBXFCE4UTIL_INSTALL_STAGING = YES
LIBXFCE4UTIL_DEPENDENCIES = host-pkgconf libglib2

LIBXFCE4UTIL_CONF_OPTS = \
	--disable-gtk-doc \
	--disable-introspection \
	--disable-vala \
	--disable-nls

$(eval $(autotools-package))
