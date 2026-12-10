# ░▒▓ UTILITIES ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern  everyday desktop utilities
# owns     viewers · qbittorrent · valent · filen-desktop · pavucontrol
# debug    which filen-desktop
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    loupe
    kdePackages.kate
    kdePackages.okular
    qbittorrent
    valent
    (filen-desktop.override { electron = electron_43; })
    pavucontrol
  ];
}
