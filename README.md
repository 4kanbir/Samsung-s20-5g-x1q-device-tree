# OrangeFox R12.1 build instructions and kernel extraction

This device tree packages the OrangeFox recovery (R12.1) device configuration for the Samsung Galaxy S20 (Snapdragon, x1q / SCG01).

## Usage
1. Place this folder at device/samsung/x1q in your AOSP/OrangeFox source tree (or add a local_manifest entry).
2. From the source root:

   . build/envsetup.sh
   lunch omni_x1q-eng
   mka recoveryimage

If the build stops due to a missing kernel image, extract the kernel zImage from the stock boot.img and place it in:

    device/samsung/x1q/prebuilt/kernel/zImage

### Extracting zImage from a stock boot.img
1. Download the stock boot.img for your firmware.
2. Use the `abootimg`/`unpack_bootimg.py` or `AIK` tools to extract the kernel, e.g.:

   ./unpack_bootimg.py boot.img
   # copy the zImage from the unpacked ramdisk or from the kernel output

3. Place `zImage` into `device/samsung/x1q/prebuilt/kernel/` and re-run the build.


## Notes
- Proprietary kernel and vendor blobs are NOT included in this repo. Do not upload them here.
- The recovery ramdisk files were taken from a TWRP extraction provided by the device owner and packaged here.
