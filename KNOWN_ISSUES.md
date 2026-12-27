# Known issues

Defects inside the MediaTek and Amazon binaries, and how we work around them, are in [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md).

## Problems

- **"Update recovery" would overwrite TWRP. Leave it off.** The option is in the first setup and in the Updater app, in the 2026-12-23 and 2026-12-24 builds, and is off by default. It writes a recovery image without the amonet microloader. Found by reading the script, not by running it. If you already turned it on, turn it off, do not reboot, and open an issue. The next build removes the option.
- **Wi-Fi driver panic, fix not proven.** When the access point rejected the first connection attempt, the kernel could panic about 40 seconds after boot. Seen twice. `patches/kernel/3-device/0008` makes the attempt fail instead. No panic since, but the situation has not come up again either.
- **`wpa_supplicant` aborts when Wi-Fi is turned off or the device shuts down.** It is a prebuilt Amazon binary. It restarts, and no visible effect was found. **Worked around in the sources, not in the 2026-12-24 zip:** see [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md).
- **Netflix and Disney+ refuse to play while root ADB is on.** Plain USB debugging is fine.
- **Netflix showed a "device not compatible" notice once, when it was opened.** A full film played normally afterwards. The cause is not known.
- **The device does not go to standby by itself.** It sleeps when the TV sends the standby command over HDMI-CEC. Once, after a restart in the evening, it stayed awake all night.
- Prime Video may show occasional stutter.
- **The video codec service crashed once, 18 seconds after it started at boot,** inside the proprietary `libMtkOmxVdecEx.so`. It restarted by itself and played protected video afterwards. If it happens during playback, the video will stop.
- **Slow, laggy YouTube playback on the Lite,** [reported by one user](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/1) on the 2026-12-23 build. Not investigated yet.
- **Possible unexplained restart and a Google Play services crash on the Lite,** reported by one user. Not explained yet: see [docs/LITE_REPORTS.md](docs/LITE_REPORTS.md).

## Security trade-offs

- SELinux is enforcing since the 2026-12-24 build, but this is a `userdebug` build, where root can turn it off. See [docs/SELINUX.md](docs/SELINUX.md).
- `userdebug`, signed with the public test keys. **Anyone can sign an update that such a build accepts.** Root can be enabled through ADB. USB debugging is off by default.
- The hardened allocator (Scudo) is replaced by jemalloc, because some old vendor libraries crash with it.
- The 4.4 kernel reports itself as 4.19.236 to eBPF, because Android 15 refuses to start networking on older versions.
- The `refcount_t` backport only makes newer code compile. It does not have the overflow protection of the real one.
- The vendor files are from Fire OS 7 and no longer receive security updates.

## Not tested

- Fire TV Stick Lite (sheldon), by us. A user has: see [docs/LITE_REPORTS.md](docs/LITE_REPORTS.md). Streaming apps are still untested there
- Magisk or other root solutions, by us. On the Lite, a user found that Magisk 30.7 works and 31.1 causes a bootloop
- HDMI-CEC, by us, apart from standby. Reported as working on the Lite
- Long Prime Video sessions, a night in standby, and days of uptime
- Bluetooth devices other than the Amazon remote, by us. One is reported as working on the Lite
- Google apps, and Google or Play certification, which this build does not have
- Devices prepared in another way
- A build from scratch with these instructions
