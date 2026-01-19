{ pkgs, dependencies, src, ... }:

pkgs.rustPlatform.buildRustPackage {
  pname = "app";
  version = "0.1.0";

  nativeBuildInputs = dependencies.nativeBuild;
  buildInputs = dependencies.bevyBuild;

  inherit src;
  
  cargoLock.lockFile = "${src}/Cargo.lock";
} 