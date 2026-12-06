# from libretro/uzdoom .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
# its build compiles tools that run during the build
export SHIM_HOST_UNMARKED=1
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DENABLE_LIBRETRO=ON"
export CMAKE_ADDL_COMP_FLAGS=""
export IOS_MINVER="14.0"
visionos_cmake
