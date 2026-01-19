let
  # 1. Standard Imports
  nixpkgs = import ./nix/nixpkgs.nix;
  pkgs = import nixpkgs {};

  # 2. Dependencies (System libs, Bevy deps)
  dependencies = import ./nix/packages.nix { inherit pkgs; };

  # 3. The App Derivation
  cargoPath = "rust/app";
  app = pkgs.callPackage ./nix/app.nix { inherit dependencies; src = cargoPath; };

  # 4. Automation (Pass pkgs and app here)
  # This imports the file and immediately calls the function with the args
  automation = import ./nix/automation.nix { inherit pkgs app; src = cargoPath; };
  
  # 5. The Shell
  # We pass dev-script explicitly from the automation set
  shell = pkgs.callPackage ./nix/shell.nix { 
    inherit app dependencies; 
    dev-script = automation.dev-script; # This maps the script to the shell input
  };
in
{
  inherit app shell;
}