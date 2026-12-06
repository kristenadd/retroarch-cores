# from libretro/mgba .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DLIBMGBA_ONLY=ON -DBUILD_LIBRETRO=ON"
visionos_cmake
