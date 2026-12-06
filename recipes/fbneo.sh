# from libretro/FBNeo .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="src/burner/libretro"
export JNI_PATH="src/burner/libretro"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
