# from libretro/bsnes-mercury .gitlab-ci.yml, job libretro-build-ios-arm64-accuracy (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="target-libretro"
export PROFILE="accuracy"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
