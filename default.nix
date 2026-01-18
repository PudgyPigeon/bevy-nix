let
  # Nix imports here
  nixpkgs = import ./nix/nixpkgs.nix;
  pkgs = import nixpkgs {# overlays = [ (import ./overlay.nix) ];
  };

  # Custom helper lib/funcs
  dependencies = import ./nix/packages.nix { inherit pkgs; };
  app = pkgs.callPackage ./nix/app.nix { inherit dependencies; };
  shell = pkgs.callPackage ./nix/shell.nix { inherit app dependencies; };
in
{
  inherit app shell;
}