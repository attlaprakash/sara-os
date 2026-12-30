################################################################################
#
# waybar
#
################################################################################

WAYBAR_VERSION = 0.15.0
WAYBAR_SITE = $(call github,Alexays,Waybar,$(WAYBAR_VERSION))
WAYBAR_LICENSE = MIT
WAYBAR_LICENSE_FILES = LICENSE
WAYBAR_DEPENDENCIES = \
	host-pkgconf \
	chrono-date \
	fmt \
	gtk-layer-shell \
	gtkmm3 \
	jsoncpp \
	libglib2 \
	libgtk3 \
	libinput \
	libnl \
	libsigc \
	libxkbcommon \
	spdlog \
	udev \
	wayland \
	wayland-protocols

WAYBAR_CONF_OPTS = \
	-Dman-pages=disabled \
	-Dtests=disabled \
	-Ddbusmenu-gtk=disabled \
	-Dpulseaudio=disabled \
	-Djack=disabled \
	-Dmpd=disabled \
	-Dsndio=disabled \
	-Dgiri=disabled \
	-Dlibnl=enabled \
	-Dlibudev=enabled \
	-Drfkill=enabled \
	-Dlibinput=enabled \
	-Dexperimental=false

ifeq ($(BR2_PACKAGE_SYSTEMD),y)
WAYBAR_DEPENDENCIES += systemd
WAYBAR_CONF_OPTS += -Dsystemd=enabled -Dlogind=enabled
else
WAYBAR_CONF_OPTS += -Dsystemd=disabled -Dlogind=disabled
endif

ifeq ($(BR2_PACKAGE_PIPEWIRE),y)
WAYBAR_DEPENDENCIES += pipewire
WAYBAR_CONF_OPTS += -Dpipewire=enabled
else
WAYBAR_CONF_OPTS += -Dpipewire=disabled
endif

ifeq ($(BR2_PACKAGE_WIREPLUMBER),y)
WAYBAR_DEPENDENCIES += wireplumber
WAYBAR_CONF_OPTS += -Dwireplumber=enabled
else
WAYBAR_CONF_OPTS += -Dwireplumber=disabled
endif

$(eval $(meson-package))
