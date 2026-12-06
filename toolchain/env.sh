# Sourced by scripts/build-core.sh: puts the shims first on PATH so a core's
# own iOS recipe (platform=ios-arm64, its iOS CMake toolchain) builds for
# visionOS.
TOOLCHAIN="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export XCRUN_REAL=/usr/bin/xcrun
export XCODEBUILD_REAL=/usr/bin/xcodebuild
export XROS_SDK="$(/usr/bin/xcrun --sdk xros --show-sdk-path)"
export IOS_SDK_REAL="$(/usr/bin/xcrun --sdk iphoneos --show-sdk-path 2>/dev/null || true)"
export XROS_MIN="${XROS_MIN:-26.0}"
export SHIMBIN="${WORK:-/tmp}/.shim-${CORENAME:-bin}"
rm -rf "$SHIMBIN" && mkdir -p "$SHIMBIN"
for t in clang clang++ cc c++ gcc g++ ; do ln -s "$TOOLCHAIN/cc-shim" "$SHIMBIN/$t" ; done
for t in xcrun xcodebuild ; do ln -s "$TOOLCHAIN/xcrun-shim" "$SHIMBIN/$t" ; done
export PATH="$SHIMBIN:$PATH"
export CC=clang CXX=clang++
export SDKROOT="$XROS_SDK"
unset IPHONEOS_DEPLOYMENT_TARGET
