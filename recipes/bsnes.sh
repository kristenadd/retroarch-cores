# from libretro/bsnes .gitlab-ci.yml, job libretro-build-ios-arm64 (make)
export MAKEFILE="GNUmakefile"
export MAKEFILE_PATH="bsnes"
export JNI_PATH="bsnes/target-libretro"
export binary="library"
export target="libretro"
export local="portable"
export platform=ios-arm64
make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j$NUMPROC platform=ios-arm64 target=libretro binary=library local=false openmp=false compiler="clang++ -std=c++17 -stdlib=libc++ -arch arm64 -isysroot $(xcodebuild -version -sdk iphoneos Path)"
