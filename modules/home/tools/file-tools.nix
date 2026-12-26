# ░▒▓ FILE-TOOLS ▓▒░ ───────────────────────────────────────────
# scope    USER
# concern  archives, metadata, disk usage, sync
# owns     p7zip · exiftool · rclone · aria2 · ncdu · proton-drive-cli · gdu · pastebinit
# debug    which -a rclone
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    p7zip
    exiftool
    rclone
    proton-drive-cli
    aria2
    ncdu
    gdu
    pastebinit
  ];
}
