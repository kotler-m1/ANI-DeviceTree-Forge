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
TARGET_BOOTLOADER_BOARD_NAME := mgvi_64_armv82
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
PLATFORM_SECURITY_PATCH := 2026-10-05
VENDOR_SECURITY_PATCH := 2026-10-05
TW_LOAD_VENDOR_MODULES := "apu_top.ko atf_logger.ko backlight_cooling.ko bluetooth.ko board_temp.ko c2ps_perf_ioctl.ko camera_af_media.ko camera_dpe_isp7sp.ko camera_eeprom_v4l2.ko ccci_util_lib.ko ccd_rpmsg.ko cfg80211.ko charger_cooling.ko clk-dbg-mt6878.ko clk-disable-unused.ko connfem.ko cpuqos_v3.ko emi-fake-eng.ko focaltech_tp.ko gz_trusty_mod.ko hbt.ko hf_manager.ko imgsensor-glue.ko iommu_test.ko load_track.ko lpm-gov-MHSP.ko main2_vcm.ko main3_vcm.ko main4_vcm.ko main_vcm.ko mali_dmabuf_test_mt6878_r44.ko mali_mgm_mt6878_r44.ko mali_prot_alloc_mt6878_r44.ko met.ko mt6369-accdet.ko mtk_battery_oc_throttling.ko mtk-btcvsd.ko mtk_ccuv.ko mtk_cm_ipi.ko mtk-composite.ko mtk-dvfsrc-start.ko mtk_gpu_hal.ko mtk_hcp.ko mtk_ioctl_powerhal.ko mtk_ioctl_touch_boost.ko mtk-ipesys-me.ko mtk_jpeg.ko mtk_low_battery_throttling.ko mtk-lpm.ko mtk-mbox.ko mtk_mdpm.ko mtk-mmdvfs-v3-start.ko mtk_perf_ioctl.ko mtk_perf_ioctl_magt.ko mtk-pm-domain-disable-unused.ko mtk-pwm.ko mtk-scp-ultra.ko mtk-ssc.ko mtk-vmm-notifier.ko nvmem-mt635x-efuse.ko pda_drv_mt6878.ko pmic_temp.ko reboot-mode.ko rps_perf.ko scheduler_ext.ko sec_nfc.ko spmi-mtk-mpu.ko sspm_v3.ko sub_vcm.ko thermal-generic-adc.ko tui-common.ko wmt_chrdev_wifi_connac2.ko ccci_auxadc.ko mtk_ccd_remoteproc.ko mac80211.ko gz_ipc_mod.ko gz_irq_mod.ko gz_log_mod.ko gz_virtio_mod.ko dw9781c.ko uload_ind.ko met_backlight_api.ko met_emi_api.ko met_scmi_api.ko met_vcore_api.ko snd-soc-mt6369.ko imgsensor.ko mtk-vmm-isp71-regulator.ko mtk_cm_mgr.ko met_gpu_adv_api.ko met_gpu_api.ko mtk_cg_peak_power_throttling.ko trace_mmstat.ko connadp.ko mtk_cpu_power_throttling.ko mtk_dynamic_loading_throttling.ko mtk_peak_power_budget.ko mtk-lpm-dbg-common-v2.ko mtk_rpmsg_mbox.ko mtk_irtx_pwm.ko mtk-ssc-dbg-v2.ko syscon-reboot-mode.ko ccmni.ko mtk_u_ether.ko met_sspm_api.ko mtk_qos.ko gz_tz_system.ko mtk_cm_mgr_mt6878.ko gps_pwr.ko wifi_cooling.ko mtk_pbm.ko mtk-lpm-plat-v1.ko mtk_tinysys_ipi.ko mtk_usb_f_rndis.ko apusys.ko mtk-swpm.ko cmdq-sec-drv.ko tmem_ffa.ko ccci_md_all.ko flashlight.ko gpueb.ko mcupm.ko met_ipi_api.ko scp.ko vcp.ko mtk-lpm-dbg-mt6878.ko cmdq-test.ko mtk_aie.ko mtk_imgsys_cmdq.ko mtk_sec_heap.ko c2k_usb.ko ccci_ccif.ko ccci_dpmaif.ko conninfra.ko conninfra_mt6653.ko mddp.ko mtk_md_power_throttling.ko mtk-pmic-oc-debug.ko aw3641e.ko met_gpueb_api.ko mtk_gpufreq_wrapper.ko fhctl.ko met_mcupm_api.ko ccci_fsm_scp.ko connscp.ko mtk-scp-audiocommon.ko mtk-vow.ko sensorhub.ko snd-soc-mtk-scp-ultra.ko mtk_aie_debug_7sp_2.ko mtk_imgsys_v4l2.ko gz_main_mod.ko mtk-cam-isp7sp.ko mtk_disp_sec.ko mtk_heap_debug.ko sapu.ko widevine_driver.ko c2k_usb_f_via_atc.ko c2k_usb_f_via_ets.ko c2k_usb_f_via_modem.ko bt_drv_6878.ko fmradio_drv_connac2x.ko gps_drv_dl_v051.ko wlan_drv_gen4m_6878.ko mtk_gpu_power_throttling.ko mtk_gpu_qos.ko mtk_gpufreq_mt6878.ko thermal_interface.ko gps_scp.ko audio_ipi.ko mtk-scp-vow.ko mtk_imgsys_isp7sp.ko ged.ko cpufreq_sugov_ext.ko mtk-swpm-cpu-dbg-v6878.ko soc_temp_lvts.ko thermal_trace.ko vtskin_temp.ko snd-soc-audiodsp-common.ko mali_kbase_mt6878_r44.ko mtk-swpm-dbg-common-v1.ko cpudvfs.ko mtk_perf_common.ko task_turbo.ko md_cooling_all.ko mtk-soc-offload-common.ko mtk-sp-spk-amp.ko snd-soc-mtk-common.ko mtk-swpm-dbg-v6878.ko powerhal_cpu_ctrl.ko snd-soc-aw882xx.ko snd-soc-mt6878-afe.ko usb_offload.ko scheduler.ko mt6878-mt6369.ko mtk_c2ps.ko mtk_core_ctl.ko mtk_fpsgo.ko mtk-vcodec-common.ko touch_boost.ko fpsgo.ko frs.ko mtk_mbraink.ko mtk-vcodec-dec-v1.ko mtk-vcodec-enc-v1.ko mtk-vcu.ko"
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
