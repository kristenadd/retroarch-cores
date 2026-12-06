# from libretro/ppsspp .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DCMAKE_TOOLCHAIN_FILE=cmake/Toolchains/ios.cmake -DLIBRETRO=ON"
export EXTRA_PATH="lib"
visionos_cmake
