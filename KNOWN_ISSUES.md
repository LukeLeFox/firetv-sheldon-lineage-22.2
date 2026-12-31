# Known issues

Defects inside the MediaTek and Amazon binaries, and how we work around them, are in [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md).

## Problems

- **"Update recovery" in the 2026-12-23 and 2026-12-24 builds would overwrite TWRP.** The option is in the first setup and in the Updater app. It writes a recovery image without the amonet microloader. Found by reading the script, not by running it. **Leave it off.** If you already turned it on, turn it off, do not reboot, and open an issue. Removed in the 2026-12-27 build.
- **Solved in the 2026-12-30 build: a kernel thread used almost one full CPU core out of four.** `kswapd0`, which frees memory, could not go to sleep while free memory was below its target, so it kept looping. On our device it used 697 seconds of CPU in the first 888 after boot, and the CPU stayed at its highest frequency even on the home screen. The cause is three changes already present in the amazon-oss kernel we started from; `patches/kernel/3-device/0009` removes them. Total CPU use on the home screen went from 26% to about 1%, and all four apps we measured opened faster. A user reports lagging menus in YouTube apps on a sheldonp: this may be the reason, but it is not confirmed yet.
- **App optimization started late.** Android compiles apps in the background when the device is idle. Our device had to be idle for 31 minutes, instead of the 5 minutes meant for Android TV. Fixed in the 2026-12-30 build. The work still waits for the next maintenance window: in our test it was due about 10 minutes after the screen went off, and the work ran when we opened the window by hand.
- **AV1 video at 1080p is too heavy for this device.** The chip has no AV1 decoder, so the CPU does the work: in our test it reached 26 to 29 frames per second at 1080p. Android still told apps that 1080p AV1 was fine. Since the 2026-12-31 build, AV1 is offered only up to 720p; H.264, HEVC and VP9 still have hardware decoders for 1080p. [A user](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/3) had YouTube videos freezing with the codec set to auto, and fixed it by choosing VP9: AV1 may be the reason, but it is not confirmed.
- **Fixed in the 2026-12-31 build: in the settings, the highlight stayed on the right for about a second when going back.** It happened with any accessibility service enabled, even one that only reads the remote's buttons, such as our TV IR Control. Now only screen readers and braille services get that delay.
- **The launcher could crash when returning to the home screen.** The PowerVR driver kept using a window that had been destroyed. Seen 3 times in 162 returns without the workaround, and 0 in 95 with it. That could still be chance; the main support is how the driver code behaves. The workaround is in the 2026-12-27 build.
- **Wi-Fi driver panic, fix not proven.** When the access point rejected the first connection attempt, the kernel could panic about 40 seconds after boot. Seen twice. `patches/kernel/3-device/0008` makes the attempt fail instead. No panic since, but the situation has not come up again either.
- **Solved with a workaround since the 2026-12-27 builds: `wpa_supplicant` crashed when Wi-Fi was turned off or the device shut down.** On our device it used to happen every time. We have not seen it in any log collected since the workaround. The defect is still inside the prebuilt Amazon binary: see [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md).
- **Netflix and Disney+ refuse to play while root ADB is on.** Plain USB debugging is fine.
- **Netflix showed a "device not compatible" notice once, when it was opened.** A full film played normally afterwards. The cause is not known.
- **The device does not go to standby by itself.** It sleeps when the TV sends the standby command over HDMI-CEC. Once, after a restart in the evening, it stayed awake all night.
- **Prime Video closed once during playback, on an unpublished build with Google apps.** Google Play services turn on Android's video statistics, where an arithmetic overflow ends the app. We think the display driver reported a wrong frame time, but we did not capture the value. The 2026-12-27 build fixes the overflow (`patches/frameworks_av`): our test on a PC reproduces the overflow in the original code and passes with the fix, and Prime Video then played for 1 hour with the statistics on. That is one run, after a crash seen only once. The older builds do not have the fix.
- Prime Video may show occasional stutter.
- **Android's key service could be slow in the first minutes after boot.** SELinux denied `keymaster` the connection to the Amazon service `kisd`: each attestation request waited 20 seconds before failing, and others queued behind it. **Fixed in the second 2026-12-27 build.** Attestation still fails, but at once: it does not work on this device.
- **The video codec service crashed twice at boot, on two different builds,** less than 30 seconds after it started, inside the proprietary `libMtkOmxVdecEx.so`. It restarted by itself both times and played video afterwards. If it happens during playback, the video will stop.
- **Slow, laggy YouTube playback on the Lite,** [reported by one user](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/1) on the 2026-12-23 build. Not investigated yet.
- **Possible unexplained restart and a Google Play services crash on the Lite,** reported by one user. Not explained yet: see [docs/LITE_REPORTS.md](docs/LITE_REPORTS.md).

## Security trade-offs

- SELinux is enforcing since the 2026-12-24 build, but this is a `userdebug` build, where root can turn it off. See [docs/SELINUX.md](docs/SELINUX.md).
- `userdebug`: root can be enabled through ADB. Builds before 2026-12-27 are signed with the public test keys: **anyone can sign an update that they accept.** Verified boot stays off, as the unlock requires. USB debugging is off by default.
- The hardened allocator (Scudo) is replaced by jemalloc, because some old vendor libraries crash with it.
- The 4.4 kernel reports itself as 4.19.236 to eBPF, because Android 15 refuses to start networking on older versions.
- The `refcount_t` backport only makes newer code compile. It does not have the overflow protection of the real one.
- `kisd` can write to the partitions with the factory DRM keys, and in its code we found no check on which service asks. The second 2026-12-27 build makes those partitions read-only in the kernel at each boot. Root can undo it.
- The vendor files are from Fire OS 7 and no longer receive security updates.

## Not tested

- Fire TV Stick Lite (sheldon), by us. A user has: see [docs/LITE_REPORTS.md](docs/LITE_REPORTS.md). Streaming apps are still untested there
- Magisk or other root solutions, by us. On the Lite, a user found that Magisk 30.7 works and 31.1 causes a bootloop. On a sheldonp, [another user](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/3) got 30.7 working after flashing TWRP again
- HDMI-CEC volume control, input switching and turning the TV on, by us. Standby and menu navigation with a Samsung TV remote work. On the Lite, HDMI-CEC is reported as working, without a list of functions
- More than about 18 hours of uptime without a restart. Our longest run was 18 hours and 13 minutes, almost all in standby, on an earlier development build
- The builds since 2026-12-27 without Google apps
- The official YouTube app and TizenTube since the 2026-12-30 build, by us. A user reports that the official app is more stable on it
- Netflix, Disney+ and Prime Video playback on the 2026-12-30 and 2026-12-31 builds, by us
- Bluetooth devices other than the Amazon remote, by us. One is reported as working on the Lite
- Google apps on more than one device: see [docs/GAPPS.md](docs/GAPPS.md). The device is not Play certified
- Devices prepared in another way
- A build from scratch with these instructions
