let
  # Common imports here
  nixpkgs = import ./nix/nixpkgs.nix;
  pkgs = import nixpkgs {
    # overlays = [ (import ./overlay.nix) ];
  };

  # Custom helper lib/funcs
  app = pkgs.callPackage ./nix/app.nix {};
  shell = pkgs.callPackage ./nix/shell.nix { inherit app; };
in
{
  inherit app shell;
}