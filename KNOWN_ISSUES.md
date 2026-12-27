# Known issues

Defects inside the MediaTek and Amazon binaries, and how we work around them, are in [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md).

## Problems

- **"Update recovery" in the 2026-12-23 and 2026-12-24 builds would overwrite TWRP.** The option is in the first setup and in the Updater app. It writes a recovery image without the amonet microloader. Found by reading the script, not by running it. **Leave it off.** If you already turned it on, turn it off, do not reboot, and open an issue. Removed in the 2026-12-27 build.
- **The launcher could crash when returning to the home screen.** The PowerVR driver kept using a window that had been destroyed. Seen 3 times in 162 returns without the workaround, and 0 in 95 with it. That could still be chance; the main support is how the driver code behaves. The workaround is in the 2026-12-27 build.
- **Wi-Fi driver panic, fix not proven.** When the access point rejected the first connection attempt, the kernel could panic about 40 seconds after boot. Seen twice. `patches/kernel/3-device/0008` makes the attempt fail instead. No panic since, but the situation has not come up again either.
- **Solved with a workaround since the 2026-12-27 builds: `wpa_supplicant` crashed when Wi-Fi was turned off or the device shut down.** On our device it used to happen every time. We have not seen it in any log collected since the workaround. The defect is still inside the prebuilt Amazon binary: see [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md).
- **Netflix and Disney+ refuse to play while root ADB is on.** Plain USB debugging is fine.
- **Netflix showed a "device not compatible" notice once, when it was opened.** A full film played normally afterwards. The cause is not known.
- **The device does not go to standby by itself.** It sleeps when the TV sends the standby command over HDMI-CEC. Once, after a restart in the evening, it stayed awake all night.
- **Prime Video closed once during playback, on an unpublished build with Google apps.** Google Play services turn on Android's video statistics, where an arithmetic overflow ends the app. We think the display driver reported a wrong frame time, but we did not capture the value. The 2026-12-27 build fixes the overflow (`patches/frameworks_av`): our test on a PC reproduces the overflow in the original code and passes with the fix, and Prime Video then played for 1 hour with the statistics on. That is one run, after a crash seen only once. The older builds do not have the fix.
- Prime Video may show occasional stutter.
- **Android's key service could be slow in the first minutes after boot.** SELinux denied `keymaster` the connection to the Amazon service `kisd`: each attestation request waited 20 seconds before failing, and others queued behind it. **Fixed in the second 2026-12-27 build.** Attestation still fails, but at once: it does not work on this device.
- **The video codec service crashed once, 18 seconds after it started at boot,** inside the proprietary `libMtkOmxVdecEx.so`. It restarted by itself and played protected video afterwards. If it happens during playback, the video will stop.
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
- Magisk or other root solutions, by us. On the Lite, a user found that Magisk 30.7 works and 31.1 causes a bootloop
- HDMI-CEC volume control, input switching and turning the TV on, by us. Standby and menu navigation with a Samsung TV remote work. On the Lite, HDMI-CEC is reported as working, without a list of functions
- More than about 18 hours of uptime without a restart. Our longest run was 18 hours and 13 minutes, almost all in standby, on an earlier development build
- The 2026-12-27 builds without Google apps
- Bluetooth devices other than the Amazon remote, by us. One is reported as working on the Lite
- Google apps on more than one device: see [docs/GAPPS.md](docs/GAPPS.md). The device is not Play certified
- Devices prepared in another way
- A build from scratch with these instructions
