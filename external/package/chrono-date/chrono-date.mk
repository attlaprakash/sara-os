################################################################################
#
# chrono-date
#
################################################################################

CHRONO_DATE_VERSION = 3.0.3
CHRONO_DATE_SITE = $(call github,HowardHinnant,date,v$(CHRONO_DATE_VERSION))
CHRONO_DATE_LICENSE = MIT
CHRONO_DATE_LICENSE_FILES = LICENSE.txt
CHRONO_DATE_INSTALL_STAGING = YES

# Header-only calendar support by default; enable tz lib using system tzdata
CHRONO_DATE_CONF_OPTS = \
	-DUSE_SYSTEM_TZ_DB=ON \
	-DBUILD_TZ_LIB=ON \
	-DENABLE_DATE_TESTING=OFF

$(eval $(cmake-package))
