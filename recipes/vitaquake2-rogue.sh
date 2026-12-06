# from libretro/vitaquake2 .gitlab-ci.yml, job libretro-build-ios-arm64-rogue (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="."
export basegame="rogue"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
