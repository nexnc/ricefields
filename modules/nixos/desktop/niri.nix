# ░▒▓ NIRI ▓▒░ ─────────────────────────────────────────────────
# scope    SYSTEM
# concern  the compositor itself (keybinds/layout are in modules/home/desktop/niri)
# owns     programs.niri · xwayland-satellite · slurp
# debug    niri validate · journalctl --user -b | grep niri
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  programs.niri = {
    enable = true;
    package = pkgs.niri;
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    slurp
  ];
}
