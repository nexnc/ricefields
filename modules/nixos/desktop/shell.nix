# ░▒▓ SHELL ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  the desktop shell (dms): package and user service
# owns     dux-shell · quickshell · systemd.user.services.dms
# debug    systemctl --user status dms · journalctl --user -u dms
# NOTE     dms expects NetworkManager, upower and power-profiles-daemon;
#          they are provided by network/ and hardware/power.nix.
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
let
  package = pkgs.dux-shell;
  extraPackages = [
    pkgs.bash
    pkgs.niri
    pkgs.flatpak
  ];
in
{
  environment.systemPackages = [ package pkgs.quickshell ] ++ extraPackages;

  systemd.user.services.dms = {
    description = "Dux Modular Shell";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    path = [
      pkgs.quickshell
      "/run/wrappers"
      "/etc/profiles/per-user/%u"
      "/nix/var/nix/profiles/default"
      "/run/current-system/sw"
    ] ++ extraPackages;
    serviceConfig = {
      ExecStart = "${package}/bin/dms run --session";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };
}
