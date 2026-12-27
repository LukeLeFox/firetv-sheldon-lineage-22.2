# SELinux

**Builds are enforcing since 2026-12-24.** The 2026-12-23 pre-release was permissive.

The device trees had no policy at all. The one here (`patches/device_amazon_mt8695-common`, from 0016) adds:

- labels for the device nodes, partitions, data directories, properties and graphics libraries in use;
- one domain for each vendor service. 18 of them used to run as `init`, and would not have started when enforcing.

No `neverallow` is disabled and none of the added domains is permissive.

## What was tested when enforcing

On one sheldonp:

- 5 boots with the previous development build and an enforcing boot image, then this build. Every vendor service starts in its own domain.
- Netflix for 1 h 55 min, Disney+ for 78 minutes, SmartTube for 1 hour, Prime Video for 1 hour (2026-12-27 build).
- Wi-Fi off and on, TV standby (42 minutes) and wake-up, installing an app, the Amazon remote.

Part of this was done on the previous development build, whose policy differs only by one property label.

## Denials that remain

- **`surfaceflinger` opening `/dev/trustzone` during protected playback**, through a MediaTek library. Android forbids this to system processes and the policy does not work around it. The access is denied and protected video plays anyway.
- **`pr_device_cert_id` connecting to `kisd`**, an Amazon service, at boot. It only fills a property that nothing in the build uses, so it stays denied. `keymaster` is allowed since the second 2026-12-27 build: see [KNOWN_ISSUES.md](../KNOWN_ISSUES.md).
- `audioserver` and the audio HAL reading a few unlabelled properties at boot. No effect found.
- Apps reading files that Android normally hides from them.

## Limits

- `userdebug` build (with public test keys before 2026-12-27): root can switch SELinux off, and enforcing alone does not make the build secure.
- Little use so far, and only [one user report](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/2) from a Lite, not verified by us. A feature nobody has tried may be blocked.

If something stopped working with this build, look for `avc:  denied` lines with `permissive=0` in `adb logcat -b all`, and include them in the report. Remove MAC addresses, serial numbers, network names and accounts first.
