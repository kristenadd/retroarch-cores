# from libretro/gambatte-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="libgambatte/libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
