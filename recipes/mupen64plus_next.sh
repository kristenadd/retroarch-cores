# from libretro/mupen64plus-libretro-nx .gitlab-ci.yml, job libretro-build-ios-arm64-gles3 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export JNI_PATH="libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
