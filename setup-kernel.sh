#!/usr/bin/env bash
# Recreates the kernel source tree used by the builds, with its history.
# Usage: setup-kernel.sh /path/to/lineage-tree/kernel/amazon/mt8695
# Needs network access: clones amazon-oss and fetches the CIP tag from kernel.org.
# KERNEL_URL and CIP_URL can point to local mirrors.
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
dest=${1:?usage: setup-kernel.sh DEST}
url=${KERNEL_URL:-https://github.com/amazon-oss/android_kernel_amazon_mt8695}
cip=${CIP_URL:-https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git}
base=b9dafff4a5df
tag=v4.4.302-cip116
want_merge=62dfc3ddb3ef1ba7a764669566ada5c08275d310
want=6f90d5b193bda065ef0f24fa2b6cd6c72eb06f65
files='arch/arm64/mm/proc.S drivers/mmc/host/mtk-sd.c drivers/nfc/fdp/i2c.c
  drivers/usb/gadget/function/rndis.c drivers/watchdog/mtk_wdt.c fs/f2fs/inline.c
  fs/f2fs/super.c fs/gfs2/glops.c include/linux/leds.h include/linux/skbuff.h
  include/net/cls_cgroup.h include/net/sock.h net/ipv4/af_inet.c'

check() { local got; got=$(git rev-parse 'HEAD^{tree}'); [ "$got" = "$1" ] || { echo "$2: tree is $got, expected $1" >&2; exit 1; }; echo "$2: ok"; }

[ ! -e "$dest" ] || { echo "$dest already exists" >&2; exit 1; }
git clone -q --no-checkout "$url" "$dest"
cd "$dest"
git checkout -q -b sheldon-22.2 "$base"
git am -q --committer-date-is-author-date "$here"/patches/kernel/1-build/*.patch

git fetch -q "$cip" "refs/tags/$tag:refs/tags/$tag"
# Stops on 12 conflicts. The 13 files go back to our side, then get the recorded resolution.
git merge -q --no-edit "$tag" >/dev/null 2>&1 || true
[ -f "$(git rev-parse --git-path MERGE_HEAD)" ] || { echo "merge did not stop on the expected conflicts" >&2; exit 1; }
# shellcheck disable=SC2086
git checkout HEAD -- $files
git apply --index "$here/patches/kernel/2-cip-merge/resolution.diff"
git commit -q --no-edit
check "$want_merge" "CIP merge"

git am -q --committer-date-is-author-date "$here"/patches/kernel/3-device/*.patch
check "$want" "kernel"
