#!/bin/bash
# Builds one core from cores.txt for visionOS and packages it the way
# libretro's buildbot does:
#   out/<name>_libretro_visionos.dylib.zip        (the dylib at the zip's root)
#   out/<name>_libretro_visionos.dylib.dSYM.zip   (its dSYM bundle)
#
# recipes/<name>.sh is the core's iOS build from libretro's CI (its job's
# variables and script), run in the core's checkout with toolchain/ in
# front of the iOS compilers and SDK, so it builds for visionOS. It may
# call visionos_cmake or visionos_cargo, below, for the CMake and Rust
# templates. patches/<name>.patch, if there is one, is applied first.
#
# usage: scripts/build-core.sh <name>
# env:   WORK (default ./work), OUT (default ./out), XROS_MIN (default 26.0),
#        JOBS (default: CPU count)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${WORK:-$ROOT/work}"
OUT="${OUT:-$ROOT/out}"
export XROS_MIN="${XROS_MIN:-26.0}"
JOBS="${JOBS:-$(sysctl -n hw.ncpu)}"
name="$1"

line=$(awk -v n="$name" '$1 == n' "$ROOT/cores.txt")
if [ -z "$line" ] ; then
    echo "error: $name is not in cores.txt" >&2
    exit 1
fi
read -r _ repo ref _ <<<"$line"
recipe="$ROOT/recipes/$name.sh"
[ -f "$recipe" ] || { echo "error: recipes/$name.sh is missing" >&2; exit 1; }

src="$WORK/$name"
mkdir -p "$WORK" "$OUT"
if [ ! -d "$src/.git" ] ; then
    git init -q "$src"
    git -C "$src" remote add origin "$repo"
fi
git -C "$src" fetch -q --depth 1 origin "$ref"
git -C "$src" checkout -q --force FETCH_HEAD
git -C "$src" clean -qffdx
git -C "$src" submodule update -q --init --recursive --depth 1 ||
    git -C "$src" submodule update -q --init --recursive ||
    echo "warning: not every submodule of $name could be fetched" >&2

if [ -f "$ROOT/patches/$name.patch" ] ; then
    git -C "$src" apply "$ROOT/patches/$name.patch"
fi

# The .libretro-ios-cmake-arm64 template, for visionOS: CMake takes an xrOS
# SDK only as visionOS, and IOS=ON keeps a core's iOS branches.
visionos_cmake() {
    local build="build/visionos" flags="${CMAKE_ADDL_COMP_FLAGS:--DIOS}"
    local -a given core_args=()
    local skip=0 a
    eval "given=(${CORE_ARGS:-})"
    # an iOS toolchain file of the core's own (ios-cmake) would undo the
    # visionOS settings below; it goes, with the options it reads
    for a in ${given[@]+"${given[@]}"} ; do
        if [ $skip = 1 ] ; then skip=0 ; continue ; fi
        case "$a" in
            --toolchain|-DCMAKE_TOOLCHAIN_FILE) skip=1 ; continue ;;
            --toolchain=*|-DCMAKE_TOOLCHAIN_FILE=*|-DPLATFORM=*|-DDEPLOYMENT_TARGET=*) continue ;;
        esac
        core_args+=("$a")
    done
    cmake -G "Unix Makefiles" \
        -DCMAKE_BUILD_TYPE=RelWithDebInfo \
        -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
        -DCMAKE_C_FLAGS="$flags" -DCMAKE_CXX_FLAGS="$flags" \
        -DIOS=ON \
        -DCMAKE_SYSTEM_NAME=visionOS \
        -DCMAKE_SYSTEM_PROCESSOR=arm64 \
        -DCMAKE_OSX_ARCHITECTURES=arm64 \
        -DCMAKE_OSX_DEPLOYMENT_TARGET="$XROS_MIN" \
        -DCMAKE_OSX_SYSROOT="$XROS_SDK" \
        -DCMAKE_C_COMPILER="$SHIMBIN/clang" \
        -DCMAKE_CXX_COMPILER="$SHIMBIN/clang++" \
        ${core_args[@]+"${core_args[@]}"} \
        -S "${CMAKE_SOURCE_ROOT:-.}" -B "$build"
    cmake --build "$build" --target "${CORENAME}_libretro" --config RelWithDebInfo -- -j"$NUMPROC"
}

# The Rust iOS template: aarch64-apple-visionos is a tier 3 target, so
# the standard library is built too. Without the shims or SDKROOT: cargo
# links build scripts for the Mac, and finds the xrOS SDK for the target.
visionos_cargo() {
    env -u SDKROOT -u CC -u CXX PATH="$PATH_BEFORE_SHIMS" \
        XROS_DEPLOYMENT_TARGET="$XROS_MIN" \
        cargo +nightly build --release \
        -Z build-std=std,panic_abort --target aarch64-apple-visionos
}

(
    cd "$src"
    export CORENAME="$name" NUMPROC="$JOBS" WORK
    # what GitLab defines for a job, which some recipes use
    export CI_PROJECT_DIR="$src" CI_COMMIT_REF_SLUG=visionos
    export PATH_BEFORE_SHIMS="$PATH"
    source "$ROOT/toolchain/env.sh"
    set +u -x
    source "$recipe"
)

# What the recipe made: the iOS name, the visionOS one, a CMake or cargo build's.
built=""
for n in "${name}_libretro_ios.dylib" "${name}_libretro_visionos.dylib" \
         "${name}_libretro.dylib" "lib${name}.dylib" ; do
    built=$(find "$src" -name "$n" -type f -not -path '*/deps/*' -not -name '*.dSYM' 2>/dev/null | head -1)
    [ -n "$built" ] && break
done
if [ -z "$built" ] ; then
    built=$(find "$src/target/aarch64-apple-visionos/release" -maxdepth 1 -name 'lib*.dylib' 2>/dev/null | head -1 || true)
fi
if [ ! -f "${built:-}" ] ; then
    echo "error: the build did not produce ${name}'s dylib" >&2
    exit 1
fi

dylib="${name}_libretro_visionos.dylib"

# What RetroArch's make-frameworks.sh and the App Store need.
info=$(vtool -show-build "$built")
echo "$info" | grep -q 'platform VISIONOS' ||
    { echo "error: $dylib is not tagged for visionOS:" >&2; echo "$info" >&2; exit 1; }
echo "$info" | grep -Eq "minos ${XROS_MIN}\$" ||
    { echo "error: $dylib minimum OS is not $XROS_MIN:" >&2; echo "$info" >&2; exit 1; }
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
