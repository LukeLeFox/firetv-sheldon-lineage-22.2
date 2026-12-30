# Credits

This port stands on other people's work.

**Base system**
- [LineageOS](https://github.com/LineageOS/android) 22.2 and [AOSP](https://source.android.com/)
- [LineageOS hardware/mediatek](https://github.com/LineageOS/android_hardware_mediatek)

**Device support**
- [amazon-oss](https://github.com/amazon-oss): [sheldon](https://github.com/amazon-oss/android_device_amazon_sheldon) and [mt8695-common](https://github.com/amazon-oss/android_device_amazon_mt8695-common) device trees, [hardware/amazon](https://github.com/amazon-oss/android_hardware_amazon), [kernel](https://github.com/amazon-oss/android_kernel_amazon_mt8695)
- [R0rt1z2](https://github.com/R0rt1z2) (Roger Ortiz): 22.1 starting tree, TWRP tree, LineageOS 18.1 for this device
- [fnschmidt](https://github.com/fnschmidt) (Florian Schmidt): LineageOS 20 trees and the MediaTek display workarounds ported here
- [LineageOS 20 releases](https://github.com/amazon-oss/releases/releases) by amazon-oss, the functional reference for this port
- Proprietary vendor files: Amazon and MediaTek, from Fire OS through the [amazon-oss vendor tree](https://github.com/amazon-oss/android_vendor_amazon_sheldon). They are not open source.

**SELinux**
- [LineageOS MediaTek SELinux policy](https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr) (Apache-2.0): reference for several labels

**Kernel**
- Linux 4.4 (GPL-2.0) with the [CIP](https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git) long-term patches, and the MediaTek and Amazon drivers from Amazon's GPL source releases

**Unlock and security research**
- k4y0z / chaosmaster, Dinolek and R0rt1z2: [kamakiri](https://github.com/amonet-kamakiri/kamakiri) and amonet
- [seb5594](https://github.com/seb5594/GhostLock-sheldon) for GhostLock on sheldon, based on [CyberMeowfia](https://github.com/NebuSec/CyberMeowfia), [IonStackQuest3](https://github.com/F-19-F/IonStackQuest3) and [gitchw's research](https://github.com/gitchw/ghostlock-cve-2026-43499)
- [accessmodifier364](https://github.com/accessmodifier364/cve-2026-43499-firetv-sheldonp-writeup): write-up on sheldonp

**My earlier work on LineageOS 18.1:** [remote reconnection fix and TV IR Control](https://github.com/LukeLeFox/firetv-sheldon-lineage-fixes). The IR codes come from [Flipper-IRDB](https://github.com/Lucaslhm/Flipper-IRDB) (CC0).

**Testing:** [PhantomVr1133](https://github.com/PhantomVr1133) on the Lite, [Lorenzo567875](https://github.com/Lorenzo567875) on a sheldonp.

**Tools:** Claude Code (Anthropic).

If I missed or misattributed anything, tell me and I will correct it.

## Guides for unlocking and recovery

Always read the first post and the latest replies: requirements depend on your Fire OS version.

- **Unlock, root, TWRP and unbrick** (kamakiri, by k4y0z): [XDA thread](https://xdaforums.com/t/unlock-root-twrp-unbrick-fire-tv-stick-3-and-fire-tv-stick-lite-sheldon-p.4410297/) · [kamakiri source, sheldon branch](https://github.com/amonet-kamakiri/kamakiri/tree/sheldon)
- **Newer Fire OS, temporary root and preloader downgrade:** [XDA thread](https://xdaforums.com/t/temp-root-downgrade-fire-tv-stick-lite-3rd-gen-sheldon-sheldonp.4800976/) · [GhostLock for sheldon](https://github.com/seb5594/GhostLock-sheldon)
- **Full guide, GhostLock + kamakiri up to LineageOS 20 or /e/OS:** [XDA thread](https://xdaforums.com/t/guide-bootloader-unlock-lineageos-20-e-os-fire-tv-stick-sheldon-sheldonp-ghostlock-kamakiri.4804384/)
- **TWRP device tree** (R0rt1z2): [GitHub](https://github.com/R0rt1z2/android_device_amazon_sheldon)

These guides were followed for this port, together with kamakiri's `boot-recovery.sh`, to get back from a bootloop.
