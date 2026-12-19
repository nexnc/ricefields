# ░▒▓ DESKTOP ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  user-side graphical session; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./niri
    ./foot.nix
    ./wezterm.nix
    ./mime.nix
    ./wayland.nix
    ./udiskie.nix
  ];
}
