DEVICE_PATH := device/lava/lxx521

# Minimal manifest compatibility
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic


# Platform & Bootloader
TARGET_BOARD_PLATFORM := mt6878
TARGET_BOOTLOADER_BOARD_NAME := k6878v1_64
TARGET_NO_BOOTLOADER := true

# Kernel & Boot Image Header
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
TARGET_NO_KERNEL := true
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# Partitions
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
AB_OTA_UPDATER := true
BOARD_USES_METADATA_PARTITION := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
# Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 11274289152
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_MAIN_SIZE := 9661579264
BOARD_MAIN_PARTITION_LIST := odm_dlkm product system system_dlkm system_ext vendor vendor_dlkm

# Verified Boot
BOARD_AVB_ENABLE := true

# Recovery fstab
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# === ANI-DeviceTree-Forge Live Patches ===
TW_THEME := portrait_hdpi
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2400
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_FASTBOOTD := true
TW_NO_SCREEN_BLANK := true
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
PLATFORM_SECURITY_PATCH := 2026-08-05
VENDOR_SECURITY_PATCH := 2026-08-05
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 2047
TW_DEFAULT_BRIGHTNESS := 1023
TW_LOAD_VENDOR_MODULES := "backlight_cooling.ko ccci_util_lib.ko cfg80211.ko charger_cooling.ko connfem.ko cpuqos_v3.ko focaltech_tp.ko gz_trusty_mod.ko mtk_battery_oc_throttling.ko mtk_ccuv.ko mtk_gpu_hal.ko mtk_ioctl_powerhal.ko mtk_ioctl_touch_boost.ko mtk_low_battery_throttling.ko mtk-mbox.ko mtk_mdpm.ko mtk_perf_ioctl.ko mtk-scp-ultra.ko pmic_temp.ko rps_perf.ko wmt_chrdev_wifi_connac2.ko ccci_auxadc.ko mac80211.ko gz_ipc_mod.ko mtk-vmm-isp71-regulator.ko connadp.ko mtk_dynamic_loading_throttling.ko mtk_rpmsg_mbox.ko ccmni.ko mtk_u_ether.ko gz_tz_system.ko mtk_pbm.ko mtk_tinysys_ipi.ko mtk_usb_f_rndis.ko cmdq-sec-drv.ko tmem_ffa.ko ccci_md_all.ko gpueb.ko scp.ko mtk_sec_heap.ko c2k_usb.ko conninfra.ko mddp.ko mtk-pmic-oc-debug.ko mtk_gpufreq_wrapper.ko mtk-scp-audiocommon.ko mtk_disp_sec.ko c2k_usb_f_via_atc.ko c2k_usb_f_via_ets.ko wlan_drv_gen4m_6878.ko thermal_interface.ko audio_ipi.ko cpufreq_sugov_ext.ko snd-soc-audiodsp-common.ko cpudvfs.ko snd-soc-mtk-common.ko powerhal_cpu_ctrl.ko usb_offload.ko scheduler.ko touch_boost.ko"
AB_OTA_UPDATER := true
ENABLE_VIRTUAL_AB := true

# OrangeFox Recovery Project Flags
OF_MAINTAINER := kotler
OF_SCREEN_H := 2400
OF_AB_DEVICE := 1
OF_VIRTUAL_AB_DEVICE := 1
OF_USE_MAGISKBOOT := 1
OF_USE_MAGISKBOOT_FOR_ALL_PATCHES := 1
OF_DONT_PATCH_ENCRYPTED_DEVICE := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER := 1
FOX_ENABLE_APP_MANAGER := 1
FOX_USE_BASH_SHELL := 1
FOX_ASH_IS_BASH := 1
FOX_USE_TAR_BINARY := 1
FOX_USE_SED_BINARY := 1
FOX_USE_XZ_UTILS := 1
FOX_USE_ZSTD_BINARY := 1
