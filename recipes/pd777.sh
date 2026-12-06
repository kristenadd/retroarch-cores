# from libretro/pd777 .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile.libretro"
export MAKEFILE_PATH="source/libretro"
export JNI_PATH="source/libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
