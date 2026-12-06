# from libretro/xmil-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile.libretro"
export MAKEFILE_PATH="libretro"
export JNI_PATH="libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
