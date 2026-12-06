# from libretro/easyrpg-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export JNI_PATH="libretro"
export TARGETNAME="easyrpg"
export DEPS_VERSION="250602"
export CMAKE_COMMON=" -DPLAYER_BUILD_LIBLCF=ON -DCMAKE_INSTALL_PREFIX=. -DCMAKE_IGNORE_PATH=/usr/include -DPLAYER_VERSION_APPEND=libretro"
export CORESUFFIX=".dylib"
export CORETARGET="."
export CMAKE_PRESET="ios-arm64-libretro-release"
export CMAKE_ARGS=" -DCMAKE_OSX_ARCHITECTURES=arm64 --fresh"
# the job has its own script
.common
build
