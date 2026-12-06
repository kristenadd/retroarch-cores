# from libretro/swanstation .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DCMAKE_BUILD_TYPE=Release"
export API_LEVEL="24"
export IOS_MINVER="12.0"
visionos_cmake
