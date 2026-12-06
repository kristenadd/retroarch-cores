# from libretro/hatarib .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="makefile.libretro"
export MAKEFILE_PATH="."
export JNI_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
