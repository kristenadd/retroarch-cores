# from libretro/play .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export API_LEVEL="19"
export BASE_CORE_ARGS="-DBUILD_LIBRETRO_CORE=ON -DBUILD_PLAY=OFF -DENABLE_AMAZON_S3=off -DBUILD_TESTS=OFF"
export CORE_ARGS="$BASE_CORE_ARGS -DCMAKE_TOOLCHAIN_FILE=deps/Dependencies/cmake-ios/ios.cmake -DTARGET_IOS=ON"
export EXTRA_PATH="Source/ui_libretro"
export LIBNAME="${CORENAME}_libretro_ios.dylib"
visionos_cmake
