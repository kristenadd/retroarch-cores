# from libretro/stella .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="src/os/libretro"
export JNI_PATH="src/os/libretro"
export OSX_BUILD_COMMIT="b52ccb02eea5e117c142421a2b5ba289f2c7c2c5"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
