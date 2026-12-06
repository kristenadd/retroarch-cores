# from libretro/rust-dos .gitlab-ci.yml, job libretro-build-ios-arm64 (rust)
export MAKEFILE="Makefile"
export MAKEFILE_PATH="."
export CARGO_TARGET_DIR="${CI_PROJECT_DIR}/target"
export MANIFEST="libretro/Cargo.toml"
export LIB="rust_dos_libretro"
export CARGO_BUILD="cargo build"
visionos_cargo
