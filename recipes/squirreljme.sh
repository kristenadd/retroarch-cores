# from libretro/SquirrelJME .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
# its build compiles tools that run during the build
export SHIM_HOST_UNMARKED=1
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CMAKE_SOURCE_ROOT="nanocoat"
export SQUIRRELJME_SPECIAL_BUILD_LIBRETRO="1"
export SQUIRRELJME_BINARY_OUTPUT_ROOT="1"
visionos_cmake
