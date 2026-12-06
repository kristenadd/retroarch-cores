# from libretro/Mesen-S .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="Libretro"
export JNI_PATH="Libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
