# SELinux

**The builds are still permissive.** `androidboot.selinux=permissive` is set in `BoardConfigCommon.mk`.

The device trees had no policy at all. The one here (`patches/device_amazon_mt8695-common`, from 0016) adds:

- labels for the device nodes, partitions, data directories, properties and graphics libraries in use;
- one domain for each vendor service. 18 of them used to run as `init`, and would not have started when enforcing.

No `neverallow` is disabled and none of the added domains is permissive.

After three boots and real use (Netflix, Disney+, Prime Video, SmartTube, standby), no denials are left from the DRM, key and other vendor services. The remaining ones come from:

- `audioserver`, the audio HAL and `surfaceflinger`, reading unlabelled properties;
- `vendor_init`, setting `sys.usb.vid`;
- apps reading files that Android normally hides from them;
- **`surfaceflinger` opening `/dev/trustzone` during protected playback**, through a MediaTek library. Android forbids this to system processes and the policy does not work around it. **Whether protected video still plays when enforcing is not known.**

Enforcing has never been tried. Do not remove the permissive flag unless you can recover from a device that does not boot.
