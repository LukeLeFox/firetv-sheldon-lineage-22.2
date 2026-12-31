# LineageOS 22.2 for Fire TV Stick 3rd Gen / Lite (sheldonp / sheldon)

Sources for an unofficial port of LineageOS 22.2 (Android 15) to the Amazon Fire TV Stick 3rd Gen and Lite (MediaTek MT8695).

> [!WARNING]
> **The current release is 2026-12-31** (`20261231_222538` in the file name). We tested it over USB on our Fire TV Stick 3rd Gen, the only device we have, **but not yet with a TV or with protected video** (Netflix, Disney+, Prime Video). The 2026-12-27 builds played protected video. It is still a `userdebug` build: install it only if you can recover a device that does not boot.

> [!CAUTION]
> **Using the 2026-12-23 or 2026-12-24 build? Never turn on "update recovery"**, in the first setup or in the Updater app. It would write a recovery without the amonet microloader over TWRP. The option is gone since the 2026-12-27 build.

This repository holds patches, pinned manifests, build scripts and documentation. The installable zip and the full kernel source are on the [Releases](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/releases) page. **The zip contains proprietary files that this project has no licence to redistribute:** see [PROPRIETARY.md](PROPRIETARY.md).

## Please read first

- **Tested on one device only:** a Fire TV Stick 3rd Gen (**sheldonp**), at home, with one remote, one TV and one Wi-Fi network. **We have no Lite (sheldon) to test on.** A user has tested it on one: see [Reported on the Lite](#reported-on-the-lite-sheldon).
- **Built with AI assistance.** Claude Code (Anthropic) did much of the porting, debugging and documentation; the builds are flashed and tested by hand. No other developer has reviewed the code yet. Reviews are welcome: see [CONTRIBUTING.md](CONTRIBUTING.md).
- **`userdebug` builds:** root can be enabled through ADB. Since the 2026-12-27 build they are signed with private keys instead of the public AOSP test keys.
- Unlocking and flashing can **permanently brick** the device. You do it at your own risk. **Never erase the preloader.**
- Not affiliated with or endorsed by LineageOS, Amazon, MediaTek or Anthropic.

## Status

Tested on sheldonp, over several development builds. Not every item was repeated on the latest one.

| Works | Notes |
|---|---|
| Boot, setup, Wi-Fi, audio | The `wpa_supplicant` crash when Wi-Fi was turned off is worked around since the 2026-12-27 builds |
| Amazon remote over Bluetooth | Pairing, and reconnection after a reboot |
| Hardware video decoding | H.264 and VP9 at 1080p. The chip has no AV1 decoder: AV1 runs on the CPU, and since the 2026-12-31 build it is offered to apps only up to 720p |
| SmartTube, Netflix, Disney+, Prime Video | With root ADB off. Longest runs: Netflix 1 h 55 min, Disney+ 78 minutes, SmartTube 1 hour, Prime Video 1 hour |
| SELinux enforcing | Since the 2026-12-24 build, with little use so far: see [docs/SELINUX.md](docs/SELINUX.md) |
| CPU use when idle | About 1% to 4% on the home screen since the 2026-12-30 build. Before, 26%, because of [a kernel defect](KNOWN_ISSUES.md) |
| TV standby and wake-up | Follows the TV through HDMI-CEC. Longest standby checked: 18 hours, with no restart or crash |
| TV remote through HDMI-CEC | Menu navigation with the remote of a Samsung TV. Volume and input switching are not tested |
| Google apps | Optional, not included. Sign-in and the Play Store work, and ROM updates keep them. Tested on one device: see [docs/GAPPS.md](docs/GAPPS.md) |

### Reported on the Lite (sheldon)

From one user, not verified by us. Details and problems: [docs/LITE_REPORTS.md](docs/LITE_REPORTS.md).

| Test | Result |
|---|---|
| Boot, Wi-Fi off and on, installing an app | Pass |
| Amazon remote, and another Bluetooth device | Pass |
| HDMI-CEC, TV standby (60 seconds) and wake-up | Pass |
| YouTube | Slow and laggy |
| SmartTube, Netflix, Disney+, Prime Video | Not tested yet |

What does not work, or is unknown, is in [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Contents

| Path | What it is |
|---|---|
| [INSTALL.md](INSTALL.md) | Requirements, installation and recovery |
| [BUILDING.md](BUILDING.md) | How to recreate the source tree and build it |
| [KNOWN_ISSUES.md](KNOWN_ISSUES.md) | Known problems, trade-offs and untested areas |
| [docs/GAPPS.md](docs/GAPPS.md) | Google apps: what works, and how to install them |
| [docs/SELINUX.md](docs/SELINUX.md) | State of the SELinux policy |
| [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md) | Defects in the MediaTek and Amazon binaries, and workarounds |
| [docs/LITE_REPORTS.md](docs/LITE_REPORTS.md) | Test reports from the Lite |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to help and how changes are checked |
| [SOURCES.md](SOURCES.md) | Where the source of the released image is |
| [PROPRIETARY.md](PROPRIETARY.md) | Files in the image that are not open source |
| [CREDITS.md](CREDITS.md) | The work this port is based on |
| `patches/` | One directory per project, in `git format-patch` format |
| `manifests/` | Local manifest, and LineageOS 22.2 pinned by commit |
| `apply-patches.sh`, `setup-kernel.sh` | Recreate the patched trees and check the result |
| `docker/Containerfile` | Build environment |

## Reporting problems

Include the model (**sheldon** or **sheldonp**), the build, and what you were doing. Logs can contain MAC addresses, serial numbers, network names and accounts: **remove them before posting.**

## Licences

Each patch is under the licence of the project it applies to: GPL-2.0 for the kernel, Apache-2.0 for the LineageOS, AOSP and device trees, unless a file says otherwise. The scripts and documentation in this repository are under the [MIT licence](LICENSE). None of these licences covers the proprietary files in the zip.
