{ pkgs, app, ... }:

pkgs.mkShell {
  # inputsFrom = [ app ];
  buildInputs = with pkgs; [
    rustc 
    cargo
    rust-analyzer
    rustfmt
    clippy
  ];
}