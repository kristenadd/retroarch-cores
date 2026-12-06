# from libretro/NuanceResurrection .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DBUILD_LIBRETRO=ON"
visionos_cmake
