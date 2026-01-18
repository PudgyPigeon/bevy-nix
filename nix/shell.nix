{ pkgs, app, dependencies, ... }:

with pkgs; 

mkShell rec {
  # inputsFrom = [ app ];
  nativeBuildInputs = dependencies.nativeBuild;
  buildInputs = dependencies.bevyBuild;
  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
}
