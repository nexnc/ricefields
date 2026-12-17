# ░▒▓ KEEPASSXC ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern Password manager 
# owns     KeePassXC
# debug    which keepassxc
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    keepassxc
    
  ];
}
