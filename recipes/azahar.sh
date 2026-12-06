# from azahar's .github/workflows/libretro.yml, job libretro-ios
export CORE_ARGS="-DENABLE_LIBRETRO=ON -DCITRA_USE_PRECOMPILED_HEADERS=OFF -DENABLE_OPT=OFF"
export IOS_MINVER=14.0
CORENAME=citra visionos_cmake
