# ░▒▓ MONITORS ▓▒░ ─────────────────────────────────────────────
# scope    HOST (writes into the USER scope)
# concern  display layout; hardware-specific, so it lives with the host
# owns     programs.niri.settings.outputs
# debug    niri msg outputs
# ──────────────────────────────────────────────────────────────

{ config, ... }:
{
  home-manager.users.${config.user.name}.programs.niri.settings.outputs."HDMI-A-1".mode = {
    width = 1366;
    height = 768;
    refresh = 59.790;
  };
}
