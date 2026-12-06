# from libretro/oberon-risc-emu .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile.libretro"
export MAKEFILE_PATH="."
export JNI_PATH="Libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
