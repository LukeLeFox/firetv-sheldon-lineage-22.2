# Building

You need a Linux PC, about 300 GB of free disk space and at least 16 GB of RAM (the builds here ran with 24 GB plus swap).

The two scripts below were tested on fresh clones: they recreate exactly the trees used by the builds. **A complete build from scratch, starting from an empty directory, has not been tested yet.**

## 1. Environment

Use the packages from the [LineageOS build guide](https://wiki.lineageos.org/devices/), or the container:

```bash
podman build -t sheldon-build docker/
```

The package versions are not pinned, so your image can differ from ours.

## 2. Sources

```bash
mkdir lineage-22.2 && cd lineage-22.2
repo init -u https://github.com/LineageOS/android.git -b lineage-22.2 --git-lfs
```

To get the same revisions as the builds, use the pinned manifest:

```bash
cp <this-repo>/manifests/pinned-lineage-22.2.xml .repo/manifests/
repo init -m pinned-lineage-22.2.xml
repo sync -c -j8
```

To follow the current branch instead, copy `manifests/sheldon.xml` to `.repo/local_manifests/` and sync. `apply-patches.sh` will then refuse the projects that have moved on: rebase those patches by hand.

## 3. Patches

```bash
<this-repo>/apply-patches.sh .
```

It stops if a project is not clean, or if the result differs from the expected tree.

## 4. Kernel

```bash
<this-repo>/setup-kernel.sh kernel/amazon/mt8695
```

The kernel is Linux 4.4 from amazon-oss (`lineage-22.1/cip`, `b9dafff4a5df`), merged with CIP `v4.4.302-cip116`, plus the patches in `patches/kernel/`. The script records the merge resolution and checks both the merge and the final tree. It is built with the GCC 4.9 prebuilt from the manifest.

## 5. Proprietary files

They are not in this repository and we have no licence to redistribute them. Extract them from a system you already have. The builds use the files of LineageOS 20 for this device, which come from Fire OS.

Put its `system` and `vendor` directories side by side in one directory, then:

```bash
cd device/amazon/mt8695-common
PYTHONPATH=../../../tools/extract-utils python3 ./extract-files.py <directory>
```

This creates `vendor/amazon/mt8695-common`.

## 6. Build

```bash
source build/envsetup.sh
lunch lineage_sheldon-bp1a-userdebug
m bacon
```

The result is `out/target/product/sheldon/lineage-22.2-*-UNOFFICIAL-sheldon.zip`. It writes `system`, `vendor` and `boot`. On an unlocked device, install it from the TWRP that comes with the unlock, which restores its boot patch after flashing.
