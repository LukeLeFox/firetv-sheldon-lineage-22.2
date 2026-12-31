# Installation

**This is a `userdebug` build for people who can recover from a device that does not boot.** Everything here is at your own risk.

## Before you start

You need all of these:

1. A Fire TV Stick 3rd Gen (**sheldonp**) or Lite (**sheldon**), already unlocked, with the TWRP that comes with the kamakiri/amonet unlock. Guides are in [CREDITS.md](CREDITS.md#guides-for-unlocking-and-recovery). **We cannot test the Lite:** one user reports that the previous build boots on it.
2. A Linux PC with `adb`, and kamakiri working on it, to get back to TWRP if the device does not boot.
3. **TrustZone from Fire OS PS7669.** The vendor files come from that version. The test device already had it. The [LineageOS 20 releases](https://github.com/amazon-oss/releases/releases) by amazon-oss require it too, and provide the update with their own instructions. Do not flash it if you already have it. It is not part of this package.
4. A backup of your data and of your partitions, stored on the PC.

Do not unlock a device just to try this build.

## What the package writes

It writes `system`, `vendor` and `boot`. It does not write the bootloader, TrustZone, the recovery or your data. **Older zips** (2026-12-23 and 2026-12-24) contain a `recovery.img`: do not flash it by hand, and never turn on "update recovery" in those builds. You would lose TWRP.

## Steps

1. Check the download against `SHA256SUMS`:

   ```bash
   sha256sum -c --ignore-missing SHA256SUMS
   ```

2. Boot into TWRP. Wipe data and cache. **This erases your apps and settings.** It is needed from any other system **and from the older pre-releases too**, because the signing keys have changed. **From the 2026-12-27 and 2026-12-30 builds you do not need the wipe:** install over it, and apps and settings stay. We did this several times on one device.
3. Copy the zip and install it:

   ```bash
   adb push lineage-22.2-20261231_222538-UNOFFICIAL-sheldon.zip /data/rom.zip
   adb shell twrp install /data/rom.zip
   ```

4. **Before rebooting**, check that the output has no errors and that it ends with amonet's `Install boot patch... OK`. Without that patch the device stays on the Fire TV logo.
5. For Google apps, follow [docs/GAPPS.md](docs/GAPPS.md) now. Otherwise reboot. The first start takes longer than the others.

USB debugging is off: turn it on in the developer options if you want to send logs. Google apps are not included.

## If it does not boot

Use kamakiri's `boot-recovery.sh` to return to TWRP, then restore your backup or install the previous system. The 2026-12-23 pre-release has SELinux permissive, so it can help to tell whether SELinux is the cause; going back to it needs a data wipe. **Never erase the preloader.**
