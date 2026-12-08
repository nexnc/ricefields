{ pkgs, ... }:

{

  imports = [
    # --- Compositor & Wallpaper ---
    ./niri.nix

    # --- Shared Wayland Tools ---
    ./wofi.nix
    ./wlogout.nix
    ./hyprlock.nix
  ];
}
