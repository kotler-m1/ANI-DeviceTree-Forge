# ANI-DeviceTree-Forge — Recovery Tree Report (`lava/lxx521`)

| Property | Value |
| :--- | :--- |
| **Device** | LAVA LAVA LXX521 (`lxx521`) |
| **Vendor / Platform** | `lava` / `mt6878` |
| **Android / API** | Android 15 (SDK 35, Shipping API 35) |
| **Kernel** | `6.1.115-android14-11-g6b18f0b574ab-ab12901745` (GKI) |
| **Partition Layout** | Virtual A/B / Dynamic (`super`) |
| **Recovery Flavor** | `orangefox` (`twrp_lxx521`) |
| **Build Target** | `vendorbootimage` |
| **Display** | `1080x2400` (`portrait_hdpi`) |
| **Generator Engine** | `ANI Built-in Skeleton + Live Patcher` |
| **Bundled GKI `.ko` Modules** | `60` |

## Safety & Testing Instructions

> **ALWAYS test with `fastboot boot` before permanently flashing!**

```bash
# 1. Boot temporarily without modifying any partition (safe!)
fastboot boot vendorboot.img
```

- **Target Scope:** Boot + Touch + ADB + USB-OTG/SD + Flashing.
- **FBE `/data` Decryption:** Stock `fileencryption=` flags were preserved as comments inside `recovery/root/system/etc/recovery.fstab`. Adding full Android 13–16+ Keymint/Gatekeeper FBE decryption requires matching vendor crypto HAL blobs and is intentionally left as an optional manual post-bringup step so the recovery boots reliably first.
- **GKI `vendor_boot` Caution:** On Android 12–16+ devices where recovery lives inside `vendor_boot`, **never** flash an untested image directly over `vendor_boot_a`/`vendor_boot_b` without keeping a backup of your stock `vendor_boot.img` (already saved inside your ANI dump!).

## Bundled Kernel Modules (`recovery/root/vendor/lib/modules/`)

- `backlight_cooling.ko`
- `ccci_util_lib.ko`
- `cfg80211.ko`
- `charger_cooling.ko`
- `connfem.ko`
- `cpuqos_v3.ko`
- `focaltech_tp.ko`
- `gz_trusty_mod.ko`
- `mtk_battery_oc_throttling.ko`
- `mtk_ccuv.ko`
- `mtk_gpu_hal.ko`
- `mtk_ioctl_powerhal.ko`
- `mtk_ioctl_touch_boost.ko`
- `mtk_low_battery_throttling.ko`
- `mtk-mbox.ko`
- `mtk_mdpm.ko`
- `mtk_perf_ioctl.ko`
- `mtk-scp-ultra.ko`
- `pmic_temp.ko`
- `rps_perf.ko`
- `wmt_chrdev_wifi_connac2.ko`
- `ccci_auxadc.ko`
- `mac80211.ko`
- `gz_ipc_mod.ko`
- `mtk-vmm-isp71-regulator.ko`
- `connadp.ko`
- `mtk_dynamic_loading_throttling.ko`
- `mtk_rpmsg_mbox.ko`
- `ccmni.ko`
- `mtk_u_ether.ko`
- `gz_tz_system.ko`
- `mtk_pbm.ko`
- `mtk_tinysys_ipi.ko`
- `mtk_usb_f_rndis.ko`
- `cmdq-sec-drv.ko`
- `tmem_ffa.ko`
- `ccci_md_all.ko`
- `gpueb.ko`
- `scp.ko`
- `mtk_sec_heap.ko`
- `c2k_usb.ko`
- `conninfra.ko`
- `mddp.ko`
- `mtk-pmic-oc-debug.ko`
- `mtk_gpufreq_wrapper.ko`
- `mtk-scp-audiocommon.ko`
- `mtk_disp_sec.ko`
- `c2k_usb_f_via_atc.ko`
- `c2k_usb_f_via_ets.ko`
- `wlan_drv_gen4m_6878.ko`
- `thermal_interface.ko`
- `audio_ipi.ko`
- `cpufreq_sugov_ext.ko`
- `snd-soc-audiodsp-common.ko`
- `cpudvfs.ko`
- `snd-soc-mtk-common.ko`
- `powerhal_cpu_ctrl.ko`
- `usb_offload.ko`
- `scheduler.ko`
- `touch_boost.ko`
