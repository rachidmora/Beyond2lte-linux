#!/bin/sh
# Usage: inspect-bootimg.sh boot.img  -- prints header values needed for kernel-info.mk
set -eu
[ $# -eq 1 ] || { echo "usage: $0 boot.img" >&2; exit 1; }
d=$(mktemp -d)
if command -v unpackbootimg >/dev/null; then
  unpackbootimg -i "$1" -o "$d"
elif command -v unpack_bootimg >/dev/null; then
  unpack_bootimg --boot_img "$1" --out "$d"
else
  echo "install android-tools / mkbootimg (unpackbootimg)" >&2; exit 1
fi
rm -rf "$d"
