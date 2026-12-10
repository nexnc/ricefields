# ░▒▓ PRINTING ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  CUPS
# owns     services.printing
# debug    lpstat -t
# ──────────────────────────────────────────────────────────────

_: {
  services.printing.enable = true;
}
