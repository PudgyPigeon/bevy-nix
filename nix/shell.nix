{ pkgs, app, dependencies, dev-script, ... }:

pkgs.mkShell rec {
  nativeBuildInputs = dependencies.nativeBuild ++ [
    dev-script
    pkgs.cargo-watch
  ];

  buildInputs =
    dependencies.appBuild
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
      # mkdir -p $HOME/.local/share/vulkan/icd.d
      # cat > $HOME/.local/share/vulkan/icd.d/nvidia_icd.json <<EOF
      # {
      #   "file_format_version": "1.0.0",
      #   "ICD": {
      #     "library_path": "/usr/lib/wsl/lib/libd3d12.so",
      #     "api_version": "1.3.0"
      #   }
      # }
      # EOF
      # export VK_ICD_FILENAMES=$HOME/.local/share/vulkan/icd.d/nvidia_icd.json

      # # Ensure Nix's GL drivers are discoverable
      # export LIBGL_DRIVERS_PATH="/run/opengl-driver/lib/dri"
      # export __EGL_VENDOR_LIBRARY_FILENAMES="/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json"
      
      # # Absolute priority for WSL and Nix GL
      export LD_LIBRARY_PATH="/run/opengl-driver/lib:/usr/lib/wsl/lib:$LD_LIBRARY_PATH"      
      # # Backend selection
      # export GALLIUM_DRIVER=d3d12
      # export WGPU_BACKEND=gl
      # export WGPU_GL_BACKEND=gles # Force GLES for WSL2 stability
      # export VK_ICD_FILENAMES=/dev/null # Disable broken Vulkan
      
      # # Display specifics
      export XDG_RUNTIME_DIR=/mnt/wslg/runtime-dir
      export WAYLAND_DISPLAY=wayland-0
      export DISPLAY=:0

      echo "--------------------------------------------------"
      echo "✅ Bevy Development Environment Loaded"
      echo "💡 Type 'dev' to run your Local CI + App"
      echo "--------------------------------------------------"
    '';
}

