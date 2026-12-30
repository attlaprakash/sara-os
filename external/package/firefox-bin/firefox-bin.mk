################################################################################
#
# firefox-bin
#
################################################################################

# Uses Mozilla's official latest-stable linux64 redirect (tar.xz).
# To pin a specific version, replace SITE/SOURCE with archive.mozilla.org URLs.
FIREFOX_BIN_VERSION = latest
FIREFOX_BIN_SITE = "https://download.mozilla.org/?product=firefox-latest-ssl&os=linux64&lang=en-US"
FIREFOX_BIN_SOURCE = firefox-$(FIREFOX_BIN_VERSION).tar.xz
FIREFOX_BIN_SITE_METHOD = wget
FIREFOX_BIN_LICENSE = MPL-2.0
FIREFOX_BIN_REDISTRIBUTE = YES

# Runtime deps only — prebuilt binary, nothing compiled
FIREFOX_BIN_DEPENDENCIES = \
	alsa-lib \
	dbus-glib \
	libgtk3 \
	libnspr \
	libnss \
	xlib_libX11 \
	xlib_libXcomposite \
	xlib_libXcursor \
	xlib_libXdamage \
	xlib_libXext \
	xlib_libXfixes \
	xlib_libXrandr \
	xlib_libXrender

define FIREFOX_BIN_EXTRACT_CMDS
	$(TAR) --strip-components=1 -C $(@D) -xf $(FIREFOX_BIN_DL_DIR)/$(FIREFOX_BIN_SOURCE)
endef

define FIREFOX_BIN_INSTALL_TARGET_CMDS
	rm -rf $(TARGET_DIR)/opt/firefox
	mkdir -p $(TARGET_DIR)/opt/firefox $(TARGET_DIR)/usr/bin \
		$(TARGET_DIR)/usr/share/applications \
		$(TARGET_DIR)/usr/share/pixmaps
	cp -a $(@D)/. $(TARGET_DIR)/opt/firefox/
	printf '#!/bin/sh\nexport MOZ_ENABLE_WAYLAND=1\nexport GDK_BACKEND=wayland\nexec /opt/firefox/firefox "$$@"\n' \
		> $(TARGET_DIR)/usr/bin/firefox
	chmod 755 $(TARGET_DIR)/usr/bin/firefox
	if [ -f $(TARGET_DIR)/opt/firefox/browser/chrome/icons/default/default128.png ]; then \
		ln -sf /opt/firefox/browser/chrome/icons/default/default128.png \
			$(TARGET_DIR)/usr/share/pixmaps/firefox.png; \
	fi
	printf '[Desktop Entry]\nName=Firefox\nComment=Browse the Web\nExec=firefox %%u\nIcon=firefox\nTerminal=false\nType=Application\nCategories=Network;WebBrowser;\nMimeType=text/html;x-scheme-handler/http;x-scheme-handler/https;\n' \
		> $(TARGET_DIR)/usr/share/applications/firefox.desktop
endef

$(eval $(generic-package))
