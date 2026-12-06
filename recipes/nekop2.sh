# from libretro/libretro-meowPC98 .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="libretro"
export GIT_SUBMODULE_STRATEGY="recursive"
export JNI_PATH="libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
