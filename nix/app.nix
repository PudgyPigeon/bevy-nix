{ pkgs, ... }:

pkgs.rustPlatform.buildRustPackage {
  pname = "app";
  version = "0.1.0";
  src = ../rust-code/app;
  cargoLock.lockFile = ../rust-code/app/Cargo.lock;
  # cargoSha256 = "0000";
} 