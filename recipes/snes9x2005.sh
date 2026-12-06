# from libretro/snes9x2005 .gitlab-ci.yml, job libretro-build-ios-arm64 (make; the file defines the job twice, so its plain build is written out here)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="."
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
