################################################################################
#
# thunar
#
################################################################################

THUNAR_VERSION_MAJOR = 4.20
THUNAR_VERSION = $(THUNAR_VERSION_MAJOR).11
THUNAR_SITE = https://archive.xfce.org/src/xfce/thunar/$(THUNAR_VERSION_MAJOR)
THUNAR_SOURCE = thunar-$(THUNAR_VERSION).tar.bz2
THUNAR_LICENSE = GPL-2.0-or-later, LGPL-2.1-or-later
THUNAR_LICENSE_FILES = COPYING
THUNAR_DEPENDENCIES = \
	host-pkgconf \
	exo \
	libglib2 \
	libgtk3 \
	libxfce4ui \
	libxfce4util \
	libxfce4windowing \
	xfconf

THUNAR_CONF_OPTS = \
	--disable-gtk-doc \
	--disable-introspection \
	--disable-nls \
	--disable-startup-notification \
	--enable-gio-unix

ifeq ($(BR2_PACKAGE_LIBGUDEV),y)
THUNAR_DEPENDENCIES += libgudev
THUNAR_CONF_OPTS += --enable-gudev
else
THUNAR_CONF_OPTS += --disable-gudev
endif

ifeq ($(BR2_PACKAGE_LIBNOTIFY),y)
THUNAR_DEPENDENCIES += libnotify
THUNAR_CONF_OPTS += --enable-notifications
else
THUNAR_CONF_OPTS += --disable-notifications
endif

$(eval $(autotools-package))
