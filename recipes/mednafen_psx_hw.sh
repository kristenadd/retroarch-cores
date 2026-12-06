# from libretro/beetle-psx-libretro .gitlab-ci.yml, job libretro-build-ios-arm64-hw (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="."
export HAVE_HW="1"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
