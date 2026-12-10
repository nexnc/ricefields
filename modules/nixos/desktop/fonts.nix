# ░▒▓ FONTS ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  installed font packages (which font each role uses: stylix.nix)
# owns     fonts.packages
# debug    fc-list | rg -i jetbrains
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    font-awesome
    noto-fonts
    noto-fonts-color-emoji
  ];
}
