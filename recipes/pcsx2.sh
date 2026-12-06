# from libretro/ps2 .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CORE_ARGS="-DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.18"
export GIT_SUBMODULE_STRATEGY="recursive"
export EXTRA_PATH="libretro"
export IOS_MINVER="12.0"
visionos_cmake
