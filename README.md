# retroarch-cores

libretro cores built for **visionOS 26** (arm64), for a native visionOS build of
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

- `cores.txt`: each core's name, git repository, pinned commit and Makefile.
- `patches/<core>.patch`: adds `platform=visionos-arm64` to a core's
  Makefile, until the core accepts it upstream. A core whose Makefile
  already has the platform needs no patch.
- `scripts/build-core.sh <core>`: fetches the pinned commit, applies the
  patch, runs `make platform=visionos-arm64`, checks the result and writes
  the two zips to `out/`.
- `scripts/publish.sh out`: uploads `out/` to both releases.
- `.github/workflows/build.yml`: builds every core in parallel on macOS and
  publishes. It runs on changes to `main`, weekly, and by hand
  (`gh workflow run build.yml`).

## Adding a core

1. Add a line to `cores.txt` (full commit hash, so builds are reproducible).
2. `tools/make-patch.sh <core>`: writes `patches/<core>.patch` from the
   core's own `tvos-arm64` block (xrOS SDK, `_visionos` target name,
   `-mtargetos=xros26.0` in place of the tvOS minimum version).
   **Read the patch**: the generator copies the tvOS block, so anything
   tvOS-specific in it comes along.
3. `scripts/build-core.sh <core>` locally, then commit.

Cores that use OpenGL ES cannot run on visionOS (it has no GLES). Build them
without their GL renderer, or wait for Vulkan through MoltenVK.

Requires Xcode 26 or later with the visionOS SDK.

## Licences

Each core keeps its own licence, from its repository at the pinned commit. Release notes name the commit of
`cores.txt` each build came from.
