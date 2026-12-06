# from libretro/holani-retro .gitlab-ci.yml, job libretro-build-ios-arm64 (rust)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CARGO_TARGET_AARCH64_APPLE_IOS_RUSTFLAGS="-Clink-arg=-undefined -Clink-arg=dynamic_lookup"
visionos_cargo
