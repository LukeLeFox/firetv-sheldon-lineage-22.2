# Contributing

Help is welcome: test reports, reviews, fixes and new ideas. This is a spare-time project with one test device.

## Where help is most useful

- **Reports from a Fire TV Stick Lite (sheldon).** We do not have one.
- **Better fixes for the MediaTek and Amazon binaries.** We work around their defects and do not plan to rewrite those drivers from scratch. If you want to try, for example by replacing one with an open source version, please do: [docs/VENDOR_BINARIES.md](docs/VENDOR_BINARIES.md) lists what we know.
- **Reviews of the existing patches.** No other developer has reviewed them yet.

## Proposing a change

1. For anything large, open an issue first, so that we can agree on the approach.
2. Send a pull request with the change as a patch in `patches/`, made with `git format-patch` on top of the current ones. If the resulting tree changes, update its hash in `apply-patches.sh`.
3. In the description, say:
   - what was wrong, and how you know (a log or a trace, for example);
   - what you changed, and why this way;
   - what you tested: model (**sheldon** or **sheldonp**), build, steps and result, including what did not work;
   - what you did not test;
   - whether you used AI tools.

## What happens next

**Nothing is merged without a careful check on our side:** we read the change, build it and, when it affects the device, test it on our 3rd Gen (sheldonp). For something that only affects the Lite, we need test results from someone who has one. This can take time, and we may ask for changes or say no.

## What we cannot accept

- Proprietary files or leaked source code, or code whose licence does not allow it here.
- Changes to the preloader, `lk`, TrustZone or the unlock itself.
- Work that bypasses DRM, or that hides from an app that the device is not certified.
- Turning off a protection, SELinux included, just to make something work, without explaining the trade-off.
- Logs with MAC addresses, serial numbers, network names or accounts: **remove them before posting.**

**Only test on a device that you can recover.** A change to the boot image or to a driver can stop it from booting: see [INSTALL.md](INSTALL.md).
