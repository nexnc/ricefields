# ░▒▓ UDISKIE ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  automount of removable drives, with a tray icon
# owns     services.udiskie
# debug    systemctl --user status udiskie
# ──────────────────────────────────────────────────────────────

_: {
  services.udiskie = {
    enable = true;
    tray = "always";
  };
}
