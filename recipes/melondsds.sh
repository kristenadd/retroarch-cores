# from libretro/melonds-ds .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export EXTRA_PATH="src/libretro"
export CORE_ARGS="--toolchain ./cmake/toolchain/ios.toolchain.cmake -DPLATFORM=OS64 -DDEPLOYMENT_TARGET=13 -DBUILD_AS_SHARED_LIBRARY=ON -Wno-deprecated"
export IOS_MINVER="13.0"
export CXXFLAGS="-Wno-deprecated-declarations -Wno-unknown-attributes"
visionos_cmake
