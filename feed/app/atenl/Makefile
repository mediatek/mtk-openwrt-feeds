# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2022 MediaTek Inc.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=atenl
PKG_RELEASE=1

PKG_LICENSE:=GPLv2
PKG_LICENSE_FILES:=

PKG_MAINTAINER:=Shayne Chen <shayne.chen@mediatek.com>
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_SOURCE_DIR:=$(PKG_BUILD_DIR)
CMAKE_BINARY_DIR:=$(PKG_BUILD_DIR)

define Package/atenl
  SECTION:=MTK Properties
  CATEGORY:=MTK Properties
  TITLE:=testmode daemon for nl80211
  SUBMENU:=Applications
  DEPENDS:=+libnl-tiny +libblkid
endef

TARGET_CFLAGS += -I$(STAGING_DIR)/usr/include/libnl-tiny
TARGET_CFLAGS += -lblkid

define Package/atenl/install
	mkdir -p $(1)/usr/sbin
	mkdir -p $(1)/lib/atenl
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/atenl $(1)/usr/sbin
	$(INSTALL_BIN) ./files/ated.sh $(1)/usr/sbin/ated
	$(INSTALL_BIN) ./files/iwpriv.sh $(1)/usr/sbin/iwpriv
	$(INSTALL_BIN) ./files/iwpriv.sh $(1)/usr/sbin/mwctl
	$(INSTALL_DATA) ./files/utils.sh $(1)/lib/atenl/utils.sh
	mkdir -p $(1)/etc/init.d
	$(INSTALL_BIN) ./files/bootcal.init $(1)/etc/init.d/bootcal
endef

$(eval $(call BuildPackage,atenl))
