# ░▒▓ WAYLAND ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  session variables and helpers for a Wayland session
# owns     XDG_SESSION_TYPE · XDG_CURRENT_DESKTOP · wl-clipboard
# debug    echo $XDG_SESSION_TYPE · wl-paste
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = [ pkgs.wl-clipboard ];

  home.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "niri";
  };
}
