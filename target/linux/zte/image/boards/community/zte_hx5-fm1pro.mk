# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN HX5-FM1Pro (CMCC HX5-FM1, vid=155):
#  - ZX279132 (4x Cortex-A53), 512 MiB DDR, 256 MiB SPI-NAND.
#  - GPON (GN28L95 / UX3326 BOSA), RTL8226B 2.5G + 3x 1GE, MT7916 Wi-Fi 6.
#  - Stock U-Boot 2016.01-rc3 boots `bootm 0x88000240#conf@132SG` and reads
#    FIT load/entry as 64-bit; use fit-64bit for both kernel and initramfs.
#  - Persistent layout is not finalized: keep both OEM kernel slots and all
#    calibration partitions read-only, and only ship the memory-boot FIT.
#    Wi-Fi backend is selected by the dedicated build workflow (mt76 by default).
define Device/zte_hx5-fm1pro
  $(Device/zte-xgpon-onu)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN HX5-FM1Pro
  DEVICE_DTS := zx279132-zte-hx5-fm1pro
  DEVICE_DTS_CONFIG := conf@132SG
  KERNEL_INITRAMFS = kernel-bin | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb with-initrd
  KERNEL = kernel-bin | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  IMAGES :=
  SUPPORTED_DEVICES += zte,hx5-fm1pro
endef
TARGET_DEVICES += zte_hx5-fm1pro
