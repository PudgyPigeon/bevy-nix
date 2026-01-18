{ pkgs, app, dependencies, ... }:

with pkgs; 

mkShell rec {
  nativeBuildInputs = dependencies.nativeBuild;
  buildInputs =
    dependencies.bevyBuild
    ++ [
      pkgs.rustc
      pkgs.cargo
      pkgs.rust-analyzer
      pkgs.rustfmt
      pkgs.clippy
    ];
  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
}
