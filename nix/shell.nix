{ pkgs, app, dependencies, dev-script, ... }:

pkgs.mkShell rec {
  nativeBuildInputs = dependencies.nativeBuild ++ [
    dev-script
    pkgs.cargo-watch
  ];

  buildInputs =
    dependencies.bevyBuild
    ++ [
      pkgs.rustc
      pkgs.cargo
      pkgs.rust-analyzer
      pkgs.rustfmt
      pkgs.clippy
      pkgs.secretscout # This is an overlay
    ];

  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath buildInputs;
  
  shellHook = ''
      export LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH
      
      echo "--------------------------------------------------"
      echo "✅ Bevy Development Environment Loaded"
      echo "💡 Type 'dev' to run your Local CI + App"
      echo "--------------------------------------------------"
    '';
}
