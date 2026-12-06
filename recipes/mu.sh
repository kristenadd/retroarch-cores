# from libretro/Mu .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile.libretro"
export MAKEFILE_PATH="libretroBuildSystem"
export JNI_PATH="libretroBuildSystem"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
