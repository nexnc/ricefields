# ░▒▓ FOOT ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  terminal emulator (colours and font come from stylix)
# owns     programs.foot
# debug    foot --check-config
# ──────────────────────────────────────────────────────────────

{ lib, ... }:
{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        pad = "16x16 center";
        resize-by-cells = "no";
      };
      csd.preferred = "none";
      mouse.hide-when-typing = "yes";
      colors-dark.alpha = lib.mkForce "0.68";
      colors-light.alpha = lib.mkForce "0.68";
    };
  };
}
