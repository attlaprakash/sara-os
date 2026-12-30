################################################################################
#
# exo
#
################################################################################

EXO_VERSION_MAJOR = 4.20
EXO_VERSION = $(EXO_VERSION_MAJOR).0
EXO_SITE = https://archive.xfce.org/src/xfce/exo/$(EXO_VERSION_MAJOR)
EXO_SOURCE = exo-$(EXO_VERSION).tar.bz2
EXO_LICENSE = GPL-2.0-or-later, LGPL-2.1-or-later
EXO_LICENSE_FILES = COPYING
EXO_INSTALL_STAGING = YES
EXO_DEPENDENCIES = \
	host-pkgconf \
	libglib2 \
	libgtk3 \
	libxfce4util \
	libxfce4ui

EXO_CONF_OPTS = \
	--disable-gtk-doc \
	--disable-nls

$(eval $(autotools-package))
