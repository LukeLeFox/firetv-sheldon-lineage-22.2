# Proprietary files in the ROM image

The Git repository contains no proprietary binaries. **The installable zip on the Releases page does:** the `vendor` partition includes about 190 files that are not open source. They are needed for video, DRM, Wi-Fi, Bluetooth and other hardware.

- They belong to their respective owners, including **Amazon, MediaTek, Imagination Technologies, Google (Widevine) and Microsoft (PlayReady)**.
- **The MIT licence of this repository does not cover them**, and neither do the GPL or Apache licences of the other parts.
- **We have no licence from their owners to redistribute them.** They are included, unmodified except for the library-name and dependency fixes listed in `extract-files.py`, because the hardware does not work without them. This is common practice for unofficial ROMs, not an authorisation.
- They come from publicly released Fire OS images, through the LineageOS 20 port for this device. Two exceptions are noted in the list: `libladder.so` comes from a Xiaomi image, and the Wi-Fi supplicant from the Fire OS image of another Amazon device.
- The complete list is `proprietary-files.txt` in the device tree, after applying `patches/device_amazon_mt8695-common`.

**Rights holders:** if you want something removed, open an issue in this repository and it will be taken down.
