# ░▒▓ SESSION ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  GTK/GLib environment so apps find schemas and shared data
# owns     environment.profileRelativeEnvVars · GSETTINGS_SCHEMA_DIR
# debug    echo $XDG_DATA_DIRS · gsettings list-schemas | head
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  environment.profileRelativeEnvVars.XDG_DATA_DIRS = [ "share" ];

  environment.sessionVariables.GSETTINGS_SCHEMA_DIR =
    "${pkgs.gsettings-desktop-schemas}/share/glib-2.0/schemas";
}
