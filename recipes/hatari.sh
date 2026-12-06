# from libretro/hatari .gitlab-ci-libretro.yml, job libretro-build-ios-arm64 (cmake)
# its build compiles tools that run during the build
export SHIM_HOST_UNMARKED=1
export CORE_ARGS="-DENABLE_LIBRETRO=ON -DENABLE_HATARI=OFF -DENABLE_TOOLS=OFF -DENABLE_STATIC_ZLIB=ON -DENABLE_STATIC_CAPSIMAGE=ON"
export EXTRA_PATH="src"
visionos_cmake
