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
device/amazon/mt8695-common eba873aadb160fbb94934602216a6e5e119c5592 88f8828d63364a54b345b393464d85d4027102f7
device/amazon/sheldon 4e73c480bb0477ad4ab3046c907ad786530a5df5 042d83aab5de9c0738fbec7c633293c2c24ac060
hardware/amazon e102efa3a1e4b9c0c30070b814a17be8cf5caff4 2ab74f855332724161a9aee897a7829c4315bf3a
hardware/interfaces 722793b7c3188e0debfa44c30948082a35dbbd0d 4e0bdb795f0a8e457a65f7fd5b91d1ac589a1ca1
packages/modules/Bluetooth 91f49c7bd4d27d157a6a57970cd2331dbd440a78 d7c0812a175643e93edccb991095f357f6453ae5
frameworks/native 83f361bdfd775e02e358d7e2ce1f60cde6f0013c 6ce1baa215283fdef4d74c3d9937f9ffeca7925a
frameworks/base e04a65fb10dcb1552a26110cc11888b1e89d8377 a3439ab47bf1fae684f04411506edd7e618875c7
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
