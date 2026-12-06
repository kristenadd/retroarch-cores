#!/bin/bash
# Builds one core from cores.txt for visionOS and packages it the way
# libretro's buildbot does:
#   out/<name>_libretro_visionos.dylib.zip        (the dylib at the zip's root)
#   out/<name>_libretro_visionos.dylib.dSYM.zip   (its dSYM bundle)
#
# usage: scripts/build-core.sh <name>
# env:   WORK (default ./work), OUT (default ./out), XROS_MIN (default 26.0),
#        JOBS (default: CPU count)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${WORK:-$ROOT/work}"
OUT="${OUT:-$ROOT/out}"
XROS_MIN="${XROS_MIN:-26.0}"
JOBS="${JOBS:-$(sysctl -n hw.ncpu)}"
name="$1"

line=$(awk -v n="$name" '$1 == n' "$ROOT/cores.txt")
if [ -z "$line" ] ; then
    echo "error: $name is not in cores.txt" >&2
    exit 1
fi
read -r _ repo ref makefile <<<"$line"

src="$WORK/$name"
mkdir -p "$WORK" "$OUT"
if [ ! -d "$src/.git" ] ; then
    git init -q "$src"
    git -C "$src" remote add origin "$repo"
fi
git -C "$src" fetch -q --depth 1 origin "$ref"
git -C "$src" checkout -q --force FETCH_HEAD
git -C "$src" clean -qfdx
git -C "$src" submodule update -q --init --recursive --depth 1

if ! grep -q 'visionos-arm64' "$src/$makefile" ; then
    patch="$ROOT/patches/$name.patch"
    if [ ! -f "$patch" ] ; then
        echo "error: $makefile has no visionos-arm64 platform and patches/$name.patch is missing" >&2
        echo "       make one with: tools/make-patch.sh $name" >&2
        exit 1
    fi
    git -C "$src" apply "$patch"
fi

dir=$(dirname "$src/$makefile")
mk=$(basename "$makefile")
dylib="${name}_libretro_visionos.dylib"

make -C "$dir" -f "$mk" platform=visionos-arm64 -j"$JOBS"

built="$dir/$dylib"
if [ ! -f "$built" ] ; then
    echo "error: the build did not produce $dylib in $dir" >&2
    ls "$dir"/*.dylib >&2 || true
    exit 1
fi

# What RetroArch's make-frameworks.sh and the App Store need.
build=$(vtool -show-build "$built")
echo "$build" | grep -q 'platform VISIONOS' ||
    { echo "error: $dylib is not tagged for visionOS:" >&2; echo "$build" >&2; exit 1; }
echo "$build" | grep -Eq "minos ${XROS_MIN}\$" ||
    { echo "error: $dylib minimum OS is not $XROS_MIN:" >&2; echo "$build" >&2; exit 1; }
cryptid=$(otool -l "$built" | awk '/cmd LC_ENCRYPTION_INFO/ { f = 1 } f && $1 == "cryptid" { print $2; exit }')
[ "$cryptid" = "0" ] ||
    { echo "error: $dylib has no unencrypted LC_ENCRYPTION_INFO_64 (App Store uploads need one)" >&2; exit 1; }
lipo -archs "$built" | grep -qx 'arm64' ||
    { echo "error: $dylib is not arm64 only: $(lipo -archs "$built")" >&2; exit 1; }

stage="$WORK/.stage-$name"
rm -rf "$stage" && mkdir -p "$stage"
cp "$built" "$stage/$dylib"
dsymutil "$stage/$dylib" -o "$stage/$dylib.dSYM"
strip -x "$stage/$dylib"
rm -f "$OUT/$dylib.zip" "$OUT/$dylib.dSYM.zip"
(cd "$stage" && zip -qry "$OUT/$dylib.zip" "$dylib" && zip -qry "$OUT/$dylib.dSYM.zip" "$dylib.dSYM")
rm -rf "$stage"

echo "built $dylib ($ref)"
