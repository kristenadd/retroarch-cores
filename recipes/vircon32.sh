# from libretro/vircon32-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DCMAKE_BUILD_TYPE=Release"
export ENABLE_OPENGLES3="1"
visionos_cmake
