# from libretro/RustyNES .gitlab-ci.yml, job libretro-build-ios-arm64 (rust)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CARGO_PROFILE_RELEASE_PANIC="unwind"
export RUSTUP_TOOLCHAIN="1.100.0"
export RUST_TARGET="aarch64-apple-ios"
visionos_cargo
