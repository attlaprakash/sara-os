################################################################################
#
# libxfce4ui
#
################################################################################

LIBXFCE4UI_VERSION_MAJOR = 4.20
LIBXFCE4UI_VERSION = $(LIBXFCE4UI_VERSION_MAJOR).3
LIBXFCE4UI_SITE = https://archive.xfce.org/src/xfce/libxfce4ui/$(LIBXFCE4UI_VERSION_MAJOR)
LIBXFCE4UI_SOURCE = libxfce4ui-$(LIBXFCE4UI_VERSION).tar.bz2
LIBXFCE4UI_LICENSE = LGPL-2.0-or-later, GPL-2.0-or-later
LIBXFCE4UI_LICENSE_FILES = COPYING
LIBXFCE4UI_INSTALL_STAGING = YES
LIBXFCE4UI_DEPENDENCIES = \
	host-pkgconf \
	libglib2 \
	libgtk3 \
	libxfce4util \
	xfconf

LIBXFCE4UI_CONF_OPTS = \
	--disable-gtk-doc \
	--disable-introspection \
	--disable-vala \
	--disable-nls \
	--disable-startup-notification

ifeq ($(BR2_PACKAGE_LIBGUDEV),y)
LIBXFCE4UI_DEPENDENCIES += libgudev
LIBXFCE4UI_CONF_OPTS += --enable-gudev
else
LIBXFCE4UI_CONF_OPTS += --disable-gudev
endif

$(eval $(autotools-package))
