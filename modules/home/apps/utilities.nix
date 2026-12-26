# ░▒▓ UTILITIES ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern  everyday desktop utilities
# owns     viewers · qbittorrent · pavucontrol
# debug    which {program}
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    loupe
    kdePackages.kate
    kdePackages.okular
    qbittorrent
    pavucontrol
  ];
}
