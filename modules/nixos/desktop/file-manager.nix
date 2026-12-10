# ░▒▓ FILE-MANAGER ▓▒░ ─────────────────────────────────────────
# scope    SYSTEM
# concern  file manager and the services it relies on
# owns     dux-files · gvfs · tumbler · thunar dbus
# debug    gio mount -l · systemctl --user status tumblerd
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  services = {
    gvfs.enable = true;
    tumbler.enable = true;
    dbus.packages = [ pkgs.thunar ];
  };

  environment.systemPackages = [ pkgs.dux-files ];
}
