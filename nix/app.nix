{ pkgs, ... }:
pkgs.rustPlatform.buildRustPackage {
  pname = "app";
  version = "0.1.0";
  src = ../app;
  cargoLock.lockFile = ../app/Cargo.lock;
  cargoSha256 = "0000";
} 