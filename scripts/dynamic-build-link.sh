#!/usr/bin/env bash
set -e  # exit on first error

echo "Running rustfmt..."
cargo fmt
    --manifest-path rust/app/Cargo.toml 
    
cargo run \
    --manifest-path rust/app/Cargo.toml \
    --features bevy/dynamic_linking