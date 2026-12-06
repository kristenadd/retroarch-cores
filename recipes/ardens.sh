# from libretro/Ardens .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DCMAKE_BUILD_TYPE=Release -DARDENS_LIBRETRO=1"
export CMAKE_SOURCE_ROOT="."
visionos_cmake
