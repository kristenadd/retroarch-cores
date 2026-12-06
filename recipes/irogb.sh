# from libretro/irogb .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DBUILD_LIBRETRO=ON -DNO_CORE_FILESYSTEM=ON"
export EXTRA_PATH="src/frontend/libretro"
visionos_cmake
