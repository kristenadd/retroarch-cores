# from scummvm's libretro build (backends/platform/libretro), as libretro-super runs it
export platform=ios-arm64
make -C backends/platform/libretro -j${NUMPROC} platform=ios-arm64 NO_WIP=0
