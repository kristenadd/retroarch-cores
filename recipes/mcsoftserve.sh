# from libretro/McSoftServe .gitlab-ci.yml, job ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="--toolchain ./cmake/toolchain/ios.toolchain.cmake -DPLATFORM=OS64"
visionos_cmake
