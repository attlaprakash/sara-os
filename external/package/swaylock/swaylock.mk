################################################################################
#
# swaylock
#
################################################################################

SWAYLOCK_VERSION = 1.8.2
SWAYLOCK_SITE = $(call github,swaywm,swaylock,v$(SWAYLOCK_VERSION))
SWAYLOCK_LICENSE = MIT
SWAYLOCK_LICENSE_FILES = LICENSE
SWAYLOCK_DEPENDENCIES = \
	host-pkgconf \
	cairo \
	gdk-pixbuf \
	libxkbcommon \
	linux-pam \
	wayland \
	wayland-protocols

SWAYLOCK_CONF_OPTS = \
	-Dpam=enabled \
	-Dgdk-pixbuf=enabled \
	-Dman-pages=disabled \
	-Dzsh-completions=false \
	-Dfish-completions=false \
	-Dbash-completions=false

$(eval $(meson-package))
