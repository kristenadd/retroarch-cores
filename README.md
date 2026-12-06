# retroarch-cores

Every iOS libretro core built for **visionOS 26** (arm64), for a native visionOS build of
RetroArch. libretro's buildbot has no visionOS builds, so this repository
makes them and publishes them as GitHub release assets.

## Downloads

| Release | Use |
|---|---|
| [`visionos-cores-latest`](../../releases/tag/visionos-cores-latest) | Rolling. RetroArch's `update-cores.sh` downloads from here. |
| `visionos-cores-YYYYMMDD` | One per day the workflow runs, so a build can pin an exact set. |

Each release has, per core, the same file names as the buildbot's:

```
<core>_libretro_visionos.dylib.zip        the dylib (stripped), at the zip's root
<core>_libretro_visionos.dylib.dSYM.zip   its debug symbols
index.txt                                 every dylib in the release, one per line
```

Download URL: `https://github.com/kristenadd/retroarch-cores/releases/download/<tag>/<file>`

Every dylib is checked before it is published: platform `VISIONOS`, minimum
OS 26.0, arm64 only, and an unencrypted `LC_ENCRYPTION_INFO_64` (App Store
uploads need one). RetroArch signs the cores when it bundles them as
frameworks, so they are not signed here.

## How it works

Every core libretro's buildbot ships for iOS (`tools/ios-cores.txt`) is built
here with its own iOS recipe, the one libretro's GitLab CI runs, and a
toolchain that turns that iOS build into a visionOS one.

- `cores.txt`: each core's name, git repository and pinned commit.
- `recipes/<core>.sh`: the core's iOS CI job written out: its variables and
  its script (most are `make platform=ios-arm64`). CMake jobs call
  `visionos_cmake`, Rust jobs `visionos_cargo`.
- `toolchain/`: `clang`, `cc`, `gcc` (and C++), `xcrun` and `xcodebuild`
  stand-ins put first on `PATH`. They answer for the iOS SDK with the xrOS
  one and replace any iOS target or minimum-version flag with
  `-target arm64-apple-xros26.0`, so an unmodified iOS build produces a
  visionOS dylib.
- `patches/<core>.patch` (optional): applied before the recipe, for a core
  whose iOS build needs a change for visionOS.
- `excluded.txt`: iOS cores not built here, and why (most need OpenGL ES,
  which visionOS does not have).
- `scripts/build-core.sh <core>`: fetches the pinned commit, runs the recipe,
  checks the result and writes the two zips to `out/`.
- `scripts/publish.sh out`: uploads `out/` to both releases.
- `.github/workflows/build.yml`: builds every core in parallel on macOS and
  publishes what built. It runs on changes to `main`, weekly, and by hand
  (`gh workflow run build.yml`).

## Updating the recipes

1. `python3 tools/fetch-ci.py ci` downloads every libretro project's
   `.gitlab-ci.yml` (slowly: git.libretro.com rate-limits).
2. `ruby tools/parse-ci.rb ci > jobs.jsonl` lists their iOS jobs.
3. `ruby tools/gen-recipes.rb jobs.jsonl tools/ios-cores.txt recipes`
   rewrites the recipes and prints each core's repository and branch; pin
   each branch to its commit with `git ls-remote` for `cores.txt`.

Cores with no iOS job in libretro's GitLab (scummvm, azahar, hatari,
hatari2014, emuscv, snes9x2005, vice_xcbm2, vice_xcbm5x0) have recipes
written by hand; check `git diff recipes/` after regenerating.

A recipe whose build compiles and runs its own tools (MAME, Hatari, ...)
sets `SHIM_HOST_UNMARKED=1`: a compile with no iOS sysroot, target or
minimum-version flag is then built for the Mac instead.

## Adding a core

1. Add a line to `cores.txt` (full commit hash, so builds are reproducible).
2. Write `recipes/<core>.sh`: the commands that build it for iOS.
3. `scripts/build-core.sh <core>` locally, then commit.

visionOS has no OpenGL ES, so a core that needs it fails to link unless its
recipe turns the GL renderer off.

Requires Xcode 26 or later with the visionOS SDK; Rust cores need a nightly
toolchain with `rust-src`.

## Licences

Each core keeps its own licence, from its repository at the pinned commit. Release notes name the commit of
`cores.txt` each build came from.
