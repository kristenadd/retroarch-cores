# libretro/hatari branch hitari2014-mercurial: libretro-super builds it with Makefile.libretro
export platform=ios-arm64
make -f Makefile.libretro -j${NUMPROC} platform=ios-arm64
