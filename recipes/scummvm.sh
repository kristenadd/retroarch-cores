# from scummvm's libretro build (backends/platform/libretro), as libretro-super runs it.
# pinned before 6678d9df67 (2026-10-31), which wraps Makefile.common's engines.mk include
# in an ifeq that the libretro Makefile.common's sed extraction cannot split

# Its Makefile.common splits a makefile with sed over NUL bytes: GNU sed and tr only.
export PATH="$(brew --prefix)/opt/gnu-sed/libexec/gnubin:$(brew --prefix)/opt/coreutils/libexec/gnubin:$PATH"
export platform=ios-arm64
make -C backends/platform/libretro -j${NUMPROC} platform=ios-arm64 NO_WIP=0
