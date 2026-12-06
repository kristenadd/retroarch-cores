#!/bin/sh
# Adds a platform=visionos-arm64 block to a libretro core Makefile, made from
# the core's own tvos-arm64 block: tvOS SDK -> xrOS SDK, _tvos -> _visionos,
# and the tvOS minimum version flag -> -mtargetos=xros$XROS_MIN.
#
# usage: add-visionos-platform.sh <Makefile> [xros-min]
# Prints the new Makefile on stdout. Fails if there is no tvos-arm64 block
# or the Makefile already knows visionos-arm64.
set -eu

mk="$1"
min="${2:-26.0}"

if grep -q 'visionos-arm64' "$mk" ; then
    echo "$mk already has visionos-arm64" >&2
    exit 2
fi
if ! grep -Eq '^[[:space:]]*else[[:space:]]+ifeq[[:space:]]*\([[:space:]]*\$\(platform\)[[:space:]]*,[[:space:]]*tvos-arm64[[:space:]]*\)' "$mk" ; then
    echo "$mk has no tvos-arm64 block" >&2
    exit 3
fi

awk -v min="$min" '
function is_open(l)  { return l ~ /^[[:space:]]*(ifeq|ifneq|ifdef|ifndef)([[:space:](]|$)/ }
function is_endif(l) { return l ~ /^[[:space:]]*endif([[:space:]#]|$)/ }
function is_else(l)  { return l ~ /^[[:space:]]*else([[:space:]#]|$)/ }
function convert(l,    had) {
    had = (l ~ /-m(appletvos|tvos)-version-min=/)
    gsub(/[[:space:]]*-mappletvos-version-min=[0-9.]+/, "", l)
    gsub(/[[:space:]]*-mtvos-version-min=[0-9.]+/, "", l)
    # a line that only carried the tvOS version flag is dropped
    if (had && l ~ /^[[:space:]]*[A-Za-z_]+[[:space:]]*[:+]?=[[:space:]]*$/) return "\001"
    gsub(/tvos-arm64/, "visionos-arm64", l)
    gsub(/_tvos/, "_visionos", l)
    gsub(/appletvos/, "xros", l)
    if (l ~ /-isysroot[[:space:]]+\$\(IOSSDK\)/ && l !~ /-mtargetos=/)
        sub(/-isysroot[[:space:]]+\$\(IOSSDK\)/, "& -mtargetos=xros" min, l)
    return l
}
{ lines[NR] = $0 }
END {
    # find the tvos block and its end (next top-level else/endif of the chain)
    start = 0
    for (i = 1; i <= NR; i++)
        if (lines[i] ~ /^[[:space:]]*else[[:space:]]+ifeq[[:space:]]*\([[:space:]]*\$\(platform\)[[:space:]]*,[[:space:]]*tvos-arm64[[:space:]]*\)/) { start = i; break }
    depth = 0
    for (j = start + 1; j <= NR; j++) {
        l = lines[j]
        if (is_open(l)) depth++
        else if (is_endif(l)) { if (depth == 0) break; depth-- }
        else if (is_else(l) && depth == 0) break
    }
    end = j - 1
    # leave trailing blank and comment lines to the block that follows
    while (end > start && (lines[end] ~ /^[[:space:]]*$/ || lines[end] ~ /^[[:space:]]*#/)) end--
    nsys = 0
    for (i = start; i <= end; i++) if (lines[i] ~ /-isysroot[[:space:]]+\$\(IOSSDK\)/) nsys++
    if (nsys == 0) { print "tvos-arm64 block has no -isysroot $(IOSSDK) compiler line" > "/dev/stderr"; exit 4 }
    for (i = 1; i <= end; i++) print lines[i]
    print ""
    print "# visionOS"
    for (i = start; i <= end; i++) { c = convert(lines[i]); if (c != "\001") print c }
    for (i = end + 1; i <= NR; i++) print lines[i]
}
' "$mk"
