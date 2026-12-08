{ pkgs, ... }:

{

  imports = [
    # --- Compositor & Wallpaper ---
    ./niri.nix

    # --- Shared Wayland Tools ---
  ];
}
