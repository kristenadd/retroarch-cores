# from libretro/desmume .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile.libretro"
export MAKEFILE_PATH="desmume/src/frontend/libretro"
export JNI_PATH="desmume/src/frontend/libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
