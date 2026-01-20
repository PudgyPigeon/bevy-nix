{ pkgs, dependencies, cargoPath, ... }:

pkgs.rustPlatform.buildRustPackage {
  pname = "app";
  version = "0.1.0";

  nativeBuildInputs = dependencies.nativeBuild;
  buildInputs = dependencies.bevyBuild;

  src = cargoPath;
  
  cargoLock.lockFile = "${cargoPath}/Cargo.lock";
}   