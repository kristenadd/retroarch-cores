#!/bin/bash
# Writes patches/<name>.patch: the core's Makefile with a visionos-arm64
# block made from its tvos-arm64 block (tools/add-visionos-platform.sh).
# Review the patch before committing it.
#
# usage: tools/make-patch.sh <name>
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${WORK:-$ROOT/work}"
name="$1"

line=$(awk -v n="$name" '$1 == n' "$ROOT/cores.txt")
[ -n "$line" ] || { echo "error: $name is not in cores.txt" >&2; exit 1; }
read -r _ repo ref makefile <<<"$line"

src="$WORK/$name"
mkdir -p "$WORK"
if [ ! -d "$src/.git" ] ; then
    git init -q "$src"
    git -C "$src" remote add origin "$repo"
fi
git -C "$src" fetch -q --depth 1 origin "$ref"
git -C "$src" checkout -q --force FETCH_HEAD
git -C "$src" clean -qfdx

tmp=$(mktemp)
"$ROOT/tools/add-visionos-platform.sh" "$src/$makefile" > "$tmp"
cp "$tmp" "$src/$makefile"
rm -f "$tmp"
git -C "$src" diff -- "$makefile" > "$ROOT/patches/$name.patch"
git -C "$src" checkout -q -- "$makefile"
echo "wrote patches/$name.patch"
