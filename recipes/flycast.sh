# from libretro/flycast-upstream .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DLIBRETRO=ON -DUSE_OPENMP=OFF -DCMAKE_OSX_DEPLOYMENT_TARGET=13.0"
export IOS_MINVER="13.0"
export MINVER="13.0"
visionos_cmake
