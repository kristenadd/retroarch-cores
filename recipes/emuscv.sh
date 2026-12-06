# libretro/libretro-emuscv has no iOS job
# its build compiles tools that run during the build
export SHIM_HOST_UNMARKED=1
export platform=ios-arm64
make -j${NUMPROC} platform=ios-arm64
