# ░▒▓ STORAGE ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  removable media and disk tools
# owns     services.udisks2 · gparted · gnome-disks
# debug    udisksctl status · lsblk
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  services.udisks2.enable = true;
  programs.gnome-disks.enable = true;
  environment.systemPackages = [ pkgs.gparted ];
  programs.fuse.enable = true;
}
