# from libretro/snes9x2005 .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="."
export USE_BLARGG_APU="1"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
