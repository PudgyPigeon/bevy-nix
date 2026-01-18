let
  nixpkgs = import ./nixpkgs.nix;
  pkgs = import nixpkgs {
    overlays = [ (import ./overlay.nix) ];
  };
in
{
  app   = pkgs.callPackage ./app.nix {};
  shell = pkgs.callPackage ./shell.nix {};
}