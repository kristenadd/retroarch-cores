# from scummvm's libretro build (backends/platform/libretro), as libretro-super runs it.
# pinned to the v2.9.1 release: master's libretro build is broken (Makefile.common
# extraction since 6678d9df67, then the SCUMM engine's Japanese fonts).
# Its Makefile.common splits a makefile with sed over NUL bytes: GNU sed and tr only.
export PATH="$(brew --prefix)/opt/gnu-sed/libexec/gnubin:$(brew --prefix)/opt/coreutils/libexec/gnubin:$PATH"
export platform=ios-arm64
cd backends/platform/libretro
# libretro-deps/libmad, on the include path, has a text file named "version"
# that today's libc++ <version> include finds first: fetched ahead, it goes.
deps_url=$(awk '$1 == "DEPS_URL_libretro-deps" { print $3 }' dependencies.mk)
deps_commit=$(awk '$1 == "DEPS_COMMIT_libretro-deps" { print $3 }' dependencies.mk)
./scripts/configure_submodules.sh "$deps_url" "$deps_commit" "$(pwd)/deps" 0 libretro-deps
rm -f deps/libretro-deps/libmad/version
# freetype's zlib leaves Byte to MacTypes.h when TARGET_OS_MAC is defined,
# as today's SDKs define it everywhere
sed -i 's/#if !defined(MACOS) \&\& !defined(TARGET_OS_MAC)/#if !defined(MACOS)/' \
    deps/libretro-deps/freetype/src/gzip/zconf.h
make -j${NUMPROC} platform=ios-arm64 NO_WIP=0 DEBUG_ALLOW_DIRTY_SUBMODULES=1
