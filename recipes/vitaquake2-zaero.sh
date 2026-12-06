# from libretro/vitaquake2 .gitlab-ci.yml, job libretro-build-ios-arm64-zaero (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="."
export basegame="zaero"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
