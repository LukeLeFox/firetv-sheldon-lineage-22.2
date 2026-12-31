# Google apps (experimental)

The ROM does not include Google apps, and we do not host them: they are Google's proprietary files. Get them from the MindTheGapps project.

**Tested on one sheldonp only**, with the builds from 2026-12-27 to 2026-12-31 and the development build before them:

| | |
|---|---|
| Package | [MindTheGapps](https://github.com/MindTheGapps) 15.0.0, arm, ATV, **minimal**: `MindTheGapps-15.0.0-arm-ATV-minimal-20261128_212528.zip` |
| sha256 | `ce5a5728da92072e630688382d8be72b28eeb0eb8bc5bbfae58e57da474fa289` |

## What to expect

- Google sign-in and the Play Store work. Disney+ and Prime Video installed from the store.
- **The Play Store reports the device as not certified.** Netflix is listed as not compatible. The Netflix TV app installed by hand opens and plays.
- **Memory is tight.** On the home screen the system needed about 100 MB more than without Google apps, and probably more in normal use. Only one streaming app at a time stays in memory. A 1080p60 test video still played at 59.9 fps, and Prime Video played for 1 hour.
- **Google's setup wizard froze on a black screen** after the Google terms, and showed a green square instead of a video. The cause is not known. Remove it as shown below: LineageOS then uses its own setup.

## Installing

Do this **before the first start** of the ROM. These steps are a cleaned-up version of what we did: on our device the setup wizard was removed after it had already frozen, followed by a data wipe.

1. Install the ROM as in [INSTALL.md](../INSTALL.md), but do not reboot.
2. Still in TWRP, install the Google apps:

   ```bash
   adb push MindTheGapps-15.0.0-arm-ATV-minimal-20261128_212528.zip /data/gapps.zip
   adb shell twrp install /data/gapps.zip
   adb shell rm /data/gapps.zip
   ```

3. Remove Google's setup wizard:

   ```bash
   adb shell 'mkdir -p /system_v && mount -o rw /dev/block/platform/soc/11230000.mmc/by-name/system /system_v && rm -r /system_v/system/product/priv-app/SetupWraithPrebuilt; umount /system_v'
   ```

4. Reboot, and add the Google account later from the settings.

## Updating the ROM

The installer saves the Google apps and puts them back. It saves them in `/tmp`, which is in memory: they take about 394 MB on a device with less than 1 GB. We moved that folder to the internal storage first. With this step we updated seven times in a row, up to the 2026-12-31 build, and kept the Google apps, the other apps and the settings every time. **Without it the update has not been tested:**

```bash
adb shell 'mkdir -p /data/bk-gapps /tmp/backupdir && mount --bind /data/bk-gapps /tmp/backupdir'
```

Install the ROM in the same TWRP session, then clean up before rebooting:

```bash
adb shell 'umount /tmp/backupdir; rm -rf /data/bk-gapps'
```

Removing the Google apps needs a new installation with a data wipe.
