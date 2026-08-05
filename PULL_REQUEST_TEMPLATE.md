# OrangeFox R12.1 device tree for Samsung Galaxy S20 Snapdragon x1q (SCG01)

This branch fixes and completes the device tree to build OrangeFox Recovery Project R12.1 for the Snapdragon S20 (x1q / SCG01) targeting Android 13.

What this branch includes
- recovery ramdisk config files taken from a working TWRP extraction provided by the device owner (no proprietary kernel blobs included):
  - recovery/root/system/etc/recovery.fstab
  - recovery/root/system/etc/twrp.flags
  - recovery/root/default.prop
  - recovery/root/prop.default
  - recovery/root/init.rc
  - recovery/root/init.recovery.qcom.rc
  - recovery/root/init.recovery.usb.rc
  - recovery/root/init.recovery.service.rc
  - recovery/root/init.recovery.ldconfig.rc
  - recovery/root/init.recovery.hlthchrg.rc
  - recovery/root/ueventd.rc

- device.mk updated to copy these files into the packaged recovery image
- BoardConfig.mk cleaned and annotated; prebuilt kernel disabled by default (no blobs added)
- README updated with OrangeFox R12.1 build steps and kernel extraction instructions

Notes and follow-ups
- No proprietary blobs (zImage, kernel, vendor blobs) have been added. If you want the zImage added to the repo, extract it from the stock boot.img and either upload just the kernel file to a temporary host (transfer.sh) or add it locally under device/samsung/x1q/prebuilt/kernel/zImage.
- The recovery.fstab and twrp.flags were copied verbatim from a working TWRP extraction provided by the device owner.

Testing instructions
1. Place this repo at device/samsung/x1q in your OrangeFox/AOSP source tree (or add a local manifest entry).
2. From the source root:
   . build/envsetup.sh
   lunch omni_x1q-eng
   mka recoveryimage

If the build stops due to a missing kernel, extract the kernel as described in README and place it in device/samsung/x1q/prebuilt/kernel/zImage, then re-run the build.

Please review and test the changes on-device. If you want any additional adjustments (themes/twres, extra init script changes), let me know and I will iterate.
