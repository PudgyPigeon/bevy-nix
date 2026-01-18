{ pkgs, package, ... }:
pkgs.mkShell {
  inputsFrom = [ package ];
  buildInputs = with pkgs; [
    rust-analyzer
    rustfmt
    clippy
  ];
}