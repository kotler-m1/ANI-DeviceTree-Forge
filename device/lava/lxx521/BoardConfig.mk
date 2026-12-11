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

# AERA Recovery Project (aera-16.0 / Android 16 bp2a) Flags
include $(DEVICE_PATH)/aera_lxx521.mk
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_PLUGIN_VALIDATION := soong-libaosprecovery_defaults soong-libguitwrp_defaults soong-libminuitwrp_defaults soong-vold_defaults
# Ensure libincfs.so, libnativewindow.so & secureclock-V1-ndk.so are always relinked into recovery
AERA_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/libincfs.so
AERA_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/libnativewindow.so
AERA_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.secureclock-V1-ndk.so
AERA_THEME := portrait_hdpi
AERA_UI_ADAPTIVE_RESOLUTION := true
AERA_FRAMERATE := 120
AERA_INCLUDE_REPACKTOOLS := true
AERA_INCLUDE_RESETPROP := true
AERA_INCLUDE_LIBRESETPROP := true
AERA_INCLUDE_LPDUMP := true
AERA_INCLUDE_LPTOOLS := true
AERA_INCLUDE_FASTBOOTD := true
AERA_INCLUDE_LOGCAT := true
AERA_INCLUDE_7ZA := true
AERA_INCLUDE_ZSTD := true
AERA_NO_SCREEN_BLANK := true
AERA_USE_DMCTL := true
AERA_SKIP_ADDITIONAL_FSTAB := true
# Prevent anti-rollback mismatch on Android 16/17 vendor partitions (OnePlus 15 AERA parity)
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
# Stability & clean runtime parity with official OnePlus 15 (infiniti) AERA port
AERA_EXCLUDE_APEX := true
AERA_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true
AERA_USE_TOOLBOX := true
AERA_INPUT_BLACKLIST := "hbtp_vm"
RECOVERY_SDCARD_ON_DATA := true
AERA_ENABLE_FS_COMPRESSION := true
AERA_COPY_RUNTIME_TO_RAM := 1
AERA_NO_RELOAD_AFTER_DECRYPTION := 1
# FBE /data Decryption (opt-in via --enable-fbe)
BOARD_USES_METADATA_PARTITION := true
AERA_INCLUDE_CRYPTO := true
AERA_INCLUDE_CRYPTO_FBE := true
AERA_INCLUDE_FBE_METADATA_DECRYPT := true
AERA_USE_FSCRYPT_POLICY := 2
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_USE_FSCRYPT_POLICY := 2
# Use device ConfigFS init.recovery.usb.rc instead of legacy android_usb default
AERA_EXCLUDE_DEFAULT_USB_INIT := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
AERA_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
AERA_MAX_BRIGHTNESS := 2047
AERA_DEFAULT_BRIGHTNESS := 1023
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
AERA_LOAD_VENDOR_MODULES := "backlight_cooling.ko ccci_util_lib.ko cfg80211.ko charger_cooling.ko connfem.ko cpuqos_v3.ko focaltech_tp.ko gz_trusty_mod.ko mtk_battery_oc_throttling.ko mtk_ccuv.ko mtk_gpu_hal.ko mtk_ioctl_powerhal.ko mtk_ioctl_touch_boost.ko mtk_low_battery_throttling.ko mtk-mbox.ko mtk_mdpm.ko mtk_perf_ioctl.ko mtk-scp-ultra.ko pmic_temp.ko rps_perf.ko wmt_chrdev_wifi_connac2.ko ccci_auxadc.ko mac80211.ko gz_ipc_mod.ko mtk-vmm-isp71-regulator.ko connadp.ko mtk_dynamic_loading_throttling.ko mtk_rpmsg_mbox.ko ccmni.ko mtk_u_ether.ko gz_tz_system.ko mtk_pbm.ko mtk_tinysys_ipi.ko mtk_usb_f_rndis.ko cmdq-sec-drv.ko tmem_ffa.ko ccci_md_all.ko gpueb.ko scp.ko mtk_sec_heap.ko c2k_usb.ko conninfra.ko mddp.ko mtk-pmic-oc-debug.ko mtk_gpufreq_wrapper.ko mtk-scp-audiocommon.ko mtk_disp_sec.ko c2k_usb_f_via_atc.ko c2k_usb_f_via_ets.ko wlan_drv_gen4m_6878.ko thermal_interface.ko audio_ipi.ko cpufreq_sugov_ext.ko snd-soc-audiodsp-common.ko cpudvfs.ko snd-soc-mtk-common.ko powerhal_cpu_ctrl.ko usb_offload.ko scheduler.ko touch_boost.ko"
AERA_LOAD_VENDOR_MODULES_EXCLUDE_GKI := true
