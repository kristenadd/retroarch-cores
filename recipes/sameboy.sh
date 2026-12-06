# from libretro/SameBoy .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="libretro"
export JNI_PATH="libretro"
export BOOTROMS_DIR="$(pwd)/BootROMs/prebuilt"   # the job's before_script
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64
