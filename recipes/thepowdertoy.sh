# from libretro/ThePowderToy .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="normal"
export CORE_ARGS="-DBUILD_LIBRETRO=ON"
export EXTRA_PATH="src"
visionos_cmake
