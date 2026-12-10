# ░▒▓ POWER ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  power daemons the desktop shell talks to
# owns     services.upower · services.power-profiles-daemon
# debug    upower -d · powerprofilesctl
# ──────────────────────────────────────────────────────────────

{ lib, ... }:
{
  services.upower.enable = lib.mkDefault true;
  services.power-profiles-daemon.enable = lib.mkDefault true;
}
