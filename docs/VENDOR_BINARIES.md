# Defects in the vendor binaries

The Wi-Fi, video, graphics and audio drivers of this device include closed files by MediaTek and Amazon, made for Fire OS 7 (Android 9). We cannot rebuild them. When one of them misbehaves on Android 15, we work around it from outside: **the defect stays in the binary.**

Rewriting these drivers from scratch is not planned here. Anyone who wants to try is welcome to do it, test it and propose it: see [CONTRIBUTING.md](../CONTRIBUTING.md).

All the workarounds below are in the zip since the **2026-12-27** build.

## Worked around

### `wpa_supplicant` (Amazon): crash when Wi-Fi is turned off

- **Defect:** when it exits, `fos_hidl_deinit` deletes its `FastConnect` HIDL object while hwbinder still holds two references to it. `libutils` treats this as fatal since Android 14.
- **Workaround:** `libutils_refbase_shim`, loaded only by this program, skips the check for such an object and then ends the process without running the static destructors. Without this second part, it crashed in `libhidlbase`, because two versions of that library are loaded.
- **Side effects:** the exit status is always 0. The object is still deleted too early, but the program has already finished its work.
- **Real fix:** a `wpa_supplicant` built from source that works with the MediaTek driver.

### Wi-Fi HAL (MediaTek): crash report when Wi-Fi is turned off

- **Defect:** it opens a directory with `opendir()` and closes only its file descriptor, never calling `closedir()`. The `fdsan` check of Android reports it with a crash dump. The process does not stop.
- **Workaround:** `libc_closedir_shim`, loaded only by this program, closes such a descriptor in the way `fdsan` expects.
- **Side effect:** a small memory leak each time, which was already there.
- **Real fix:** a Wi-Fi HAL built from source.

**Test of both, on one sheldonp:** Wi-Fi turned off and on three times with the final version, and one complete shutdown. No crash and no crash report; Wi-Fi reconnected every time, in about 4 seconds. Before, `wpa_supplicant` crashed every time.

### PowerVR graphics driver: launcher crash when returning to the home screen

- **Defect:** when a program makes a context current without a surface, the driver keeps its pointer to the previous window. If that window is then destroyed, the next `glFinish` uses its freed mutex and Android ends the process.
- **Workaround:** the Android renderer keeps a 1x1 off-screen surface current instead of none. A property turns this on for this device only.
- **Test:** 3 crashes in 162 returns to the home screen without it, 0 in 95 with it. Not conclusive on its own.
- **Real fix:** a corrected driver from Imagination or MediaTek.

### Display driver: Prime Video closed during playback (cause not confirmed)

- **Defect:** the crash was an integer overflow in Android's own video statistics (`VideoRenderQualityTracker`), which Google Play services turn on. The likely trigger is a wrong frame time from the display driver. **We did not capture the value, so this is a hypothesis.**
- **Workaround:** Android now treats negative and very long frame durations as unknown.
- **Test:** on a PC, a new unit test overflows in the original code and passes with the fix. On the device, 1 hour of Prime Video with the statistics on. The crash had happened only once.
- **Side effect:** none known. A wrong frame time is ignored without a message in the log.

### Log noise

During a protected film, about 85% of the log lines came from the graphics memory library (`MTK_GRALLOC`, 62%), the audio mixer (15%) and the video composer (8%), and pushed out the useful ones. They are diagnostic messages, not errors.

- **Filter:** `persist.log.tag.*` in `vendor.prop`. Only warnings and errors are kept for `MTK_GRALLOC`, `hwcomposer`, `MTKTEEClient` and `OEMCryptoCENC`; `AudioFlinger` also keeps information messages. **This hides the messages, it does not change what the drivers do.**
- **Result:** 69% fewer lines while playing a video in SmartTube.
- **To see everything again,** until the next reboot: `adb shell setprop log.tag.MTK_GRALLOC V`, and the same for the others.

The audio line ("throttle end") comes from Android itself, which slows the mixer down when the driver accepts data early. In a 20-second measurement during playback there were no underruns and no delayed writes, so nothing was changed.

## Not solved

- **`libMtkOmxVdecEx.so` (video codec):** crashed once, 18 seconds after it started at boot, then restarted by itself. It looks like a timing problem. We cannot reproduce it.
- **Protected video opens TrustZone from `surfaceflinger`,** through a MediaTek library. Android forbids it and the policy denies it; playback works anyway. See [SELINUX.md](SELINUX.md).
- **Wi-Fi kernel driver:** possible panic when the access point rejects the first connection. This driver is open source and has a fix, not proven yet. See [KNOWN_ISSUES.md](../KNOWN_ISSUES.md).
