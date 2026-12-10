# ░▒▓ CREATIVE ▓▒░ ─────────────────────────────────────────────
# scope    USER
# concern  recording and image editing
# owns     obs-studio · gimp
# debug    obs --verbose
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    obs-studio
    gimp
  ];
}
