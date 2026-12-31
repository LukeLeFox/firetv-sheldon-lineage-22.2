# Test reports from the Fire TV Stick Lite (sheldon)

We do not have a Lite. These results were reported by [PhantomVr1133](https://github.com/PhantomVr1133), and we have not verified them. Thank you!

| Test | Result | Report |
|---|---|---|
| Boot | Pass | [1](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/1), [2](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues/2) |
| Amazon remote | Pass | 1, 2 |
| Wi-Fi off and on | Pass: it reconnected, but `wpa_supplicant` crashed | 2 |
| TV standby and wake-up, 60 seconds | Pass | 2 |
| HDMI-CEC | Pass; the functions tried are not listed | 2 |
| A Bluetooth device other than the remote | Pass; the device is not named | 2 |
| Installing an app | Pass | 2 |
| Apps and features that worked on the previous build | Pass | 2 |
| YouTube | Slow and laggy; app and resolution not known yet. The 2026-12-30 build fixes a possible cause, not confirmed | 1 |
| Magisk 30.7 | Works | 1 |
| Magisk 31.1 | Bootloop; going back to 30.7 fixed it | 1 |
| SmartTube, Netflix, Disney+, Prime Video | Not tested | 2 |
| A night in standby, days of uptime | Not tested | 2 |

- **Report 1:** 25 December 2026, before the 2026-12-24 build was published.
- **Report 2:** tests of 25 December 2026, with SELinux enforcing. This points to the 2026-12-24 build, but the date of the zip is not confirmed.

## Problems in report 2

- **Google Play services crashed when starting.** This ROM does not include Google apps. Package and version are not known yet. We saw a crash at the same point once on our sheldonp, at the first start after installing the 2026-12-31 build: Google Play services restarted by itself within a second. The cause is not known.
- **`wpa_supplicant` aborted.** Probably the known crash described in [VENDOR_BINARIES.md](VENDOR_BINARIES.md); we have not seen the trace.
- **Possible unexplained restart.** The device had been up for 3 minutes, about 9 minutes after a planned reboot. The boot history shows `shutdown,userrequested`, which may or may not be the same event.
- **SELinux denials** were logged at every stage. We have only the counts, so we cannot say whether they matter.

If you have a Lite, please [open an issue](https://github.com/LukeLeFox/firetv-sheldon-lineage-22.2/issues) with your results. Streaming apps are the most useful test.
