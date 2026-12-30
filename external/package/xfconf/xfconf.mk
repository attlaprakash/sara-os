################################################################################
#
# xfconf
#
################################################################################

XFCONF_VERSION_MAJOR = 4.20
XFCONF_VERSION = $(XFCONF_VERSION_MAJOR).0
XFCONF_SITE = https://archive.xfce.org/src/xfce/xfconf/$(XFCONF_VERSION_MAJOR)
XFCONF_SOURCE = xfconf-$(XFCONF_VERSION).tar.bz2
XFCONF_LICENSE = GPL-2.0-only, LGPL-2.0-or-later
XFCONF_LICENSE_FILES = COPYING
XFCONF_INSTALL_STAGING = YES
XFCONF_DEPENDENCIES = host-pkgconf libglib2 libxfce4util

XFCONF_CONF_OPTS = \
	--disable-gtk-doc \
	--disable-introspection \
	--disable-vala \
	--disable-nls \
	--disable-perl-bindings

$(eval $(autotools-package))
