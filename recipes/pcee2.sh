# from libretro/pcee2-libretro .gitlab-ci.yml, job libretro-build-ios-arm64 (cmake)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export GIT_SUBMODULE_STRATEGY="recursive"
export CORE_ARGS="-DENABLE_LIBRETRO=ON -DENABLE_QT_UI=OFF -DENABLE_TESTS=OFF -DDISABLE_ADVANCE_SIMD=ON -DSHADERC_STATIC=ON -DUSE_VULKAN=OFF -DCMAKE_PREFIX_PATH=$CI_PROJECT_DIR/deps -DSHADERC_LIBRARY=$CI_PROJECT_DIR/deps/lib/libshaderc_combined.a -DCMAKE_FIND_ROOT_PATH=$CI_PROJECT_DIR/deps -DCMAKE_MACOSX_BUNDLE=OFF"
export MAKE_ARGS="pcee2-libretro"
export EXTRA_PATH="bin"
export PCEE2_APPLE_PLATFORM="ios"
visionos_cmake
