# ░▒▓ TOOLCHAINS ▓▒░ ───────────────────────────────────────────
# scope    USER
# concern  pcb designing
# owns     kicad
# debug    which kicad
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kicad
  ];

}
