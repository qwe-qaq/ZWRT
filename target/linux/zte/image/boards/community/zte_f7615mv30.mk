# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN F7615MV30 (vid=83 / 0x53):
#  - ZX279133 (dual Cortex-A53), 512 MiB DDR (inherited 32 MiB PON NPU SE-DDR
#    @ 0x91000000 + board-specific 32 MiB Wi-Fi WOE offload @ 0x9ce00000 +
#    576 KiB EL3 secmon @ 0x9ff70000), 256 MiB SPI-NAND.
#  - OEM A/B dual-slot flash map: kernel1/kernel2 40 MiB each @ 0x01700000 /
#    0x03f00000, osgi1/osgi2 50 MiB each, plugin_data 53 MiB, with the first
#    23 MiB (u-boot/others/parameter tags/wlan/usercfg/middle) kept read-only.
#    The JFFS2 rootfs is nested inside the kernel slot, so the shared
#    `linux,ubi` layout of Device/zte-xgpon-onu-nand-ubi does not apply.
#  - 1x 2.5G RTL8226B @ MDIO0 PHY1 (NPPT + XPCS0 + UNI SerDes 2500Base-X,
#    reset on gpio0.8) + 3x 1G internal GE PHYs + dual USB xHCI.
#  - XG-PON BOSA Semtech GN28L97 on the SoC I2C1 pads (gpio0.9/gpio0.10),
#    calibration blobs loaded from "parameter tags" / "wlan" / "usercfg" by
#    zte-pon-calibrate.
#  - MediaTek MT7916 DBDC Wi-Fi 6 (dual PCIe HIF, 192 KiB 0x7916 caldata in
#    the JFFS2 "wlan" partition) via OpenWrt native mac80211/mt76
#    (kmod-mt7915e) + zte-wlan-caldata.
#  - First version is initramfs-only (RAM boot): IMAGES is emptied because
#    the OEM A/B + nested-JFFS2 layout has not been validated for persistent
#    flashing, so no sysupgrade.bin is produced.

define Device/zte_f7615mv30
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7615MV30
  DEVICE_DTS := zx279133-zte-f7615mv30
  KERNEL_SIZE := 40960k
  DEVICE_PACKAGES += \
	kmod-mt7915e \
	kmod-mt7916-firmware \
	wpad-openssl \
	zte-wlan-caldata
  SUPPORTED_DEVICES := zte,f7615mv30 zte,zxhn-f7615mv30
  IMAGES :=
endef
TARGET_DEVICES += zte_f7615mv30
