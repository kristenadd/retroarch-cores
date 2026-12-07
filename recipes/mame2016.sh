# from libretro/mame2016-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
# its build compiles tools that run during the build
export SHIM_HOST_UNMARKED=1
export MAKEFILE="Makefile.libretro"
export MAKEFILE_PATH="."
export REGENIE="0"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
