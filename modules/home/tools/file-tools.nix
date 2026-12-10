# ░▒▓ FILE-TOOLS ▓▒░ ───────────────────────────────────────────
# scope    USER
# concern  archives, metadata, disk usage, sync
# owns     p7zip · exiftool · rclone · aria2 · filen-cli · ncdu · gdu · pastebinit
# debug    which -a rclone
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    p7zip
    exiftool
    rclone
    aria2
    filen-cli
    ncdu
    gdu
    pastebinit
  ];
}
