# Source code of the released image

| Part | Source |
|---|---|
| Kernel (GPL-2.0) | `kernel-source-sheldon-22.2.tar.xz`, published next to the zip: the complete tree the image was built from. `setup-kernel.sh` recreates the same tree with its history |
| Kernel configuration | `mt8695_defconfig` plus `amazon/sheldon.config`, both in that tree |
| Everything else that is open source | The public repositories in `manifests/pinned-lineage-22.2.xml`, at the listed revisions, plus `patches/` |
| Build steps | [BUILDING.md](BUILDING.md) |
| Proprietary files | No source available: see [PROPRIETARY.md](PROPRIETARY.md) |

If something is missing, open an issue.
