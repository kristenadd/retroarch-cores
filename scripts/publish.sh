#!/bin/bash
# Publishes the zips in <dir> as release assets, with an index.txt listing
# the dylibs (one name per line, which update-cores.sh reads in place of the
# buildbot's directory page):
#   visionos-cores-latest     rolling; assets replaced, stale ones removed
#   visionos-cores-YYYYMMDD   dated; made once per day, for pinning
#
# usage: scripts/publish.sh <dir>     (needs gh, with GH_REPO set or a repo checkout)
set -euo pipefail

dir="$1"
shopt -s nullglob
zips=("$dir"/*_libretro_visionos.dylib.zip)
if [ ${#zips[@]} -eq 0 ] ; then
    echo "error: no cores to publish in $dir" >&2
    exit 1
fi

for z in "${zips[@]}" ; do basename "$z" .zip ; done | sort > "$dir/index.txt"
assets=("$dir"/*.zip "$dir/index.txt")
cores=$(wc -l < "$dir/index.txt" | tr -d ' ')
notes="visionOS 26 builds of $cores libretro cores for RetroArch, from cores.txt at $(git rev-parse --short HEAD)."

# One asset at a time, waiting out GitHub's secondary rate limit, which a
# few hundred uploads at once run into.
upload() {
    local tag="$1" a try
    shift
    for a in "$@" ; do
        for try in 1 2 3 4 5 6 ; do
            if gh release upload "$tag" --clobber "$a" ; then
                break
            fi
            [ $try = 6 ] && { echo "error: could not upload $a" >&2 ; return 1 ; }
            sleep $((30 * try))
        done
        sleep 1
    done
}

latest=visionos-cores-latest
if ! gh release view "$latest" >/dev/null 2>&1 ; then
    gh release create "$latest" --prerelease --title "visionOS cores (latest)" --notes "$notes"
else
    gh release edit "$latest" --notes "$notes"
fi
upload "$latest" "${assets[@]}"

# Drop assets of cores no longer built.
keep=$(for a in "${assets[@]}" ; do basename "$a" ; done)
gh release view "$latest" --json assets --jq '.assets[].name' | while read -r name ; do
    if ! grep -qxF "$name" <<<"$keep" ; then
        gh release delete-asset "$latest" "$name" --yes
    fi
done

dated="visionos-cores-$(date -u +%Y%m%d)"
if ! gh release view "$dated" >/dev/null 2>&1 ; then
    gh release create "$dated" --prerelease --title "visionOS cores $(date -u +%Y-%m-%d)" --notes "$notes"
fi
upload "$dated" "${assets[@]}"
echo "published $cores cores to $latest and $dated"
