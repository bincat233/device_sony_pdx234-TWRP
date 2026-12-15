#!/usr/bin/env bash
# Run once on a freshly synced OrangeFox source tree.
set -euo pipefail
base=$(cd "$(dirname "$0")/.." && pwd)
source "$base/sources.env"
root=$(cd "${1:?usage: prepare.sh ORANGEFOX_ROOT}" && pwd)
recovery="$root/bootable/recovery"
sony="$root/device/sony"
[[ -f "$recovery/minuitwrp/events.cpp" ]] || { echo "Missing OrangeFox recovery in $root" >&2; exit 1; }
for name in pdx234 sm8550-common; do
    if [[ -e "$sony/$name" || -L "$sony/$name" ]]; then
        echo "Refusing to overwrite $sony/$name" >&2
        exit 1
    fi
done

framework=("$base"/patches/recovery/{gesture-zones,haptics}.patch)
git -C "$recovery" apply --check "${framework[@]}"
mkdir -p "$sony"
stage=$(mktemp -d "$sony/.pdx234-XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
prepare_device() {
    local name=$1 rev=$2
    local dir="$stage/$name" patch="$base/patches/device/$name.patch"
    git init -q "$dir"
    git -C "$dir" fetch --no-tags --depth=1 "https://github.com/sony-sm8550-TWRP/device_sony_${name}-TWRP.git" "$rev"
    git -C "$dir" checkout -q --detach "$rev"
    git -C "$dir" apply --index --whitespace=nowarn --check "$patch"
    git -C "$dir" apply --index --whitespace=nowarn "$patch"
    echo "$name $rev -> $(git -C "$dir" write-tree)"
}
prepare_device pdx234 "$PDX234_REV"
prepare_device sm8550-common "$COMMON_REV"
git -C "$recovery" apply "${framework[@]}"
for name in pdx234 sm8550-common; do
    mv -T "$stage/$name" "$sony/$name"
done
