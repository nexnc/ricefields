# ░▒▓ BROWSER ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  web browser and mail client
# owns     librewolf · thunderbird · BROWSER · MOZ_ENABLE_WAYLAND
# debug    xdg-settings get default-web-browser
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    librewolf
    thunderbird
  ];

  home.sessionVariables = {
    BROWSER = "librewolf";
    MOZ_ENABLE_WAYLAND = "1";
  };
}
