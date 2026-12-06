# from libretro/dolphin .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DLIBRETRO=ON -DENABLE_LTO=ON"
export CMAKE_ADDL_COMP_FLAGS=""
export IOS_MINVER="14.0"
visionos_cmake
