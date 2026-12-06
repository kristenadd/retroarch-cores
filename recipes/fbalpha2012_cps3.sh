# from libretro/fbalpha2012_cps3 .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="makefile.libretro"
export MAKEFILE_PATH="svn-current/trunk"
export JNI_PATH="svn-current/trunk/projectfiles/libretro-android"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
