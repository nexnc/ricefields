# ░▒▓ GAMING-USER ▓▒░ ──────────────────────────────────────────
# scope    USER
# concern  game launchers and Wine/DXVK tuning (Steam itself: modules/nixos/gaming)
# owns     prismlauncher · lutris · gamescope · DXVK_ASYNC · RADV_PERFTEST
# debug    MANGOHUD=1 gamescope -- <game> · env | rg 'DXVK|RADV'
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    gamescope
    protontricks
    wine-wayland
    lutris
  ];

  home.sessionVariables = {
    DXVK_ASYNC = "1";
    RADV_PERFTEST = "gpl";
  };
}
