{ pkgs, app, ... }:
pkgs.mkShell {
  inputsFrom = [ app ];
  buildInputs = with pkgs; [
    rust-analyzer
    rustfmt
    clippy
  ];
}