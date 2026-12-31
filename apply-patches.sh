#!/usr/bin/env bash
# Applies the patches to a synced LineageOS 22.2 tree.
# Usage: apply-patches.sh /path/to/lineage-tree [project...]
#   project: a path in the table below; default: all of them.
# Refuses to touch a project that is not clean or not on the expected base commit.
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
tree=$(cd -- "${1:?usage: apply-patches.sh TREE [project...]}" && pwd); shift

# path | base commit | resulting tree
table='
device/amazon/mt8695-common eba873aadb160fbb94934602216a6e5e119c5592 203ba6b3503d9bdc9a45e0c04a60a45078cfc9aa
device/amazon/sheldon 4e73c480bb0477ad4ab3046c907ad786530a5df5 9a9d6b29f3a99009560a73f12bc6317c1634ebfd
hardware/amazon e102efa3a1e4b9c0c30070b814a17be8cf5caff4 7bcbc8c9454ebe8c3c9a0b36576023324b53114a
hardware/interfaces 722793b7c3188e0debfa44c30948082a35dbbd0d 4e0bdb795f0a8e457a65f7fd5b91d1ac589a1ca1
packages/modules/Bluetooth 91f49c7bd4d27d157a6a57970cd2331dbd440a78 d7c0812a175643e93edccb991095f357f6453ae5
frameworks/av 4c3f6b246607b0fa0eb189abccb9b22472b9ee6a c5d17b73b0378255dca101401d1a6d9ff9d8f84c
frameworks/native 83f361bdfd775e02e358d7e2ce1f60cde6f0013c 6ce1baa215283fdef4d74c3d9937f9ffeca7925a
frameworks/base e04a65fb10dcb1552a26110cc11888b1e89d8377 8f12c9d9d99a5fb23858c5d0b8f3f0a14651dfb1
packages/apps/TvSettings e28159d0295af65b6a06ba715c9c69554e36e596 9f7413eb99d4fd92aa5916b8d3c5d68a65f8998f
build/make ab5acb1281035ebc9b0f190baf22ef3ea896106e 01d958e7abe496a0c82c93e34b0397705b134dab
system/memory/lmkd 4812ac8dbb7efa0bc01789d80ee7604e456f10f5 0fd7fba8f5f08ecb51df0cef994ff8900b7f0961'

while read -r path base want; do
  [ -n "$path" ] || continue
  if [ $# -gt 0 ] && [[ " $* " != *" $path "* ]]; then continue; fi
  dir=$tree/$path; patches=$here/patches/${path//\//_}
  [ -d "$dir" ] || { echo "$path: missing" >&2; exit 1; }
  [ -z "$(git -C "$dir" status --porcelain)" ] || { echo "$path: not clean" >&2; exit 1; }
  head=$(git -C "$dir" rev-parse HEAD)
  if [ "$(git -C "$dir" rev-parse 'HEAD^{tree}')" = "$want" ]; then echo "$path: already patched"; continue; fi
  [ "$head" = "$base" ] || { echo "$path: HEAD is $head, expected $base" >&2; exit 1; }
  git -C "$dir" checkout -q -b sheldon-22.2
  git -C "$dir" am -q --committer-date-is-author-date "$patches"/*.patch
  got=$(git -C "$dir" rev-parse 'HEAD^{tree}')
  [ "$got" = "$want" ] || { echo "$path: tree is $got, expected $want" >&2; exit 1; }
  echo "$path: ok"
done <<< "$table"
