# from libretro/emir .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export EXTRA_PATH="apps/ymir-libretro"
export CORE_ARCH_ARGS=""
export CORE_ARGS="-DYmir_ENABLE_LIBRETRO=ON -DYmir_DEV_BUILD=OFF -DYmir_ENABLE_GPU_API=OFF $CORE_ARCH_ARGS"
export GIT_SUBMODULE_STRATEGY="recursive"
export IOS_MINVER="14.0"
visionos_cmake
