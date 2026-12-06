# from libretro/applewin .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DBUILD_LIBRETRO=ON -DENABLE_NETWORKING=OFF -G Ninja"
export GIT_SUBMODULE_STRATEGY="recursive"
export IOS_MINVER="13.0"
export EXTRA_PATH="source/frontends/libretro"
visionos_cmake
