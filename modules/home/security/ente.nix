# ░▒▓ ENTE ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  2FA, Photo Backup
# owns     ente-auth, ente-desktop (electron)
# debug    which ente-auth, which ente-dekstop 
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ente-auth
    ente-desktop
    
  ];
}
