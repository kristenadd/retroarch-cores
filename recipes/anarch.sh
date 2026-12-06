# from libretro/anarch-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DCMAKE_BUILD_TYPE=Release"
visionos_cmake
