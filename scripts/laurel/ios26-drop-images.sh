#!/bin/sh
# Mi A3 iOS 26: a boot image built WITHOUT some series patches, for a bisect by build (not by kill switch); host only.
#   scripts/bg.sh ios26-drop scripts/laurel/ios26-drop-images.sh NAME PATCHFILE... [-- NAME PATCHFILE... ]...
#   PATCHFILE: a name under patches/laurel/xnu/ or patches/laurel/xnu-12377/post/ (e.g. 2994-laurel-lock-timeout.patch, post/9022-...)
# Each set: the files are moved aside, the kernel is built (kernel-ios26-linux.sh, ~100 s), the rw image goes to
# out/laurel-ios26/drop/NAME/laurel-uefi-boot.img with the records and marks of `dual-boot.sh image rw`, then the files come back.
# The kernel stamp of such an image says "-dirty" and its series hash is the reduced one. EXTRA_ARGS as ios26-fast-flash.sh (default ufsqueue=0).
set -eu
cd "$(dirname "$0")/../.."
. scripts/lib/env.sh
D=$OUT/laurel/dualboot; RESULT=$D/first-boot.result; PREWRITE=$D/pre-write-backup
_inst=$(sed -n 's/^installed .* \([0-9a-f]\{64\}\)$/\1/p' "$RESULT" 2>/dev/null | tail -1)
_fws=; [ ! -f "$PREWRITE" ] || _fws=$(sed -n 1p "$PREWRITE")/SHA256SUMS
ASIDE=$OUT/laurel-ios26/drop/aside; mkdir -p "$ASIDE"
restore() { for f in "$ASIDE"/*; do [ -e "$f" ] || continue; b=$(basename "$f"); case "$b" in 9*) mv "$f" "patches/laurel/xnu-12377/post/$b" ;; *) mv "$f" "patches/laurel/xnu/$b" ;; esac; done; git checkout -q docs/laurel_sprout/ios26-kernel-series.txt 2>/dev/null || true; }
trap restore EXIT
run_set() {
  name=$1; shift
  echo "== $name: without $*"
  for p in "$@"; do b=$(basename "$p"); src=patches/laurel/xnu/$b; [ -e "$src" ] || src=patches/laurel/xnu-12377/post/$b; [ -e "$src" ] || { echo "no $p"; exit 1; }; mv "$src" "$ASIDE/$b"; done
  w=$OUT/laurel-ios26/drop/$name; mkdir -p "$w"
  sh scripts/laurel/kernel-ios26-linux.sh > "$w/kernel.log" 2>&1 || { tail -5 "$w/kernel.log"; echo "drop: $name kernel FAILED"; restore; exit 1; }
  grep "boot line" "$w/kernel.log" | tail -1
  env UEFI_W="$w" LAUREL_READONLY=0 IOSROOT_HEAD_SHA="$_inst" FW_B_SUMS="$_fws" LAUREL_PANIC_SECS=0 EXTRA_ARGS="${EXTRA_ARGS:-ufsqueue=0}" \
    sh scripts/laurel/ios26-image.sh > "$w/image.log" 2>&1 || { tail -5 "$w/image.log"; echo "drop: $name image FAILED"; restore; exit 1; }
  scripts/laurel/android-guard.sh boot-image "$w/laurel-uefi-boot.img" > /dev/null || { echo "drop: the guard refuses $name"; restore; exit 1; }
  echo "   $w/laurel-uefi-boot.img  $(sha256sum "$w/laurel-uefi-boot.img" | cut -c1-16)"
  restore
}
set_name=; set_files=
for a in "$@"; do
  if [ "$a" = -- ]; then run_set "$set_name" $set_files; set_name=; set_files=; continue; fi
  if [ -z "$set_name" ]; then set_name=$a; else set_files="$set_files $a"; fi
done
[ -z "$set_name" ] || run_set "$set_name" $set_files
echo "ios26-drop: done"
