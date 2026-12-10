# ░▒▓ FLATPAK ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  flatpak runtime
# owns     services.flatpak
# debug    flatpak list
# ──────────────────────────────────────────────────────────────

_: {
  services.flatpak.enable = true;
}
