{ pkgs, ... }:

let
  bevyBuild = [
    pkgs.libudev-zero
    pkgs.alsa-lib-with-plugins
    pkgs.vulkan-loader
    pkgs.xorg.libX11
    pkgs.xorg.libXcursor
    pkgs.xorg.libXi
    pkgs.xorg.libXrandr
    pkgs.libxkbcommon
    pkgs.wayland
  ];

  nativeBuild = [
    pkgs.pkg-config
  ];
in
{
  inherit bevyBuild nativeBuild;
}
