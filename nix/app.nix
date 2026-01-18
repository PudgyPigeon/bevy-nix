{ pkgs, dependencies, ... }:

pkgs.rustPlatform.buildRustPackage {
  pname = "app";
  version = "0.1.0";

  nativeBuildInputs = dependencies.nativeBuild;
  buildInputs = dependencies.bevyBuild;

  src = ../rust/app;
  cargoLock.lockFile = ../rust/app/Cargo.lock;
} 