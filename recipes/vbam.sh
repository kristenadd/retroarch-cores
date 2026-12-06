# from libretro/vbam-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="src/libretro"
export GIT_SUBMODULE_STRATEGY="recursive"
export JNI_PATH="src/libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
