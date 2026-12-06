# from libretro/piece-emu .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CMAKE_SOURCE_ROOT="src"
export EXTRA_PATH="libretro"
export CORE_ARGS="-DPIECE_LIBRETRO_ONLY=ON"
export IOS_MINVER="13.0"
visionos_cmake
