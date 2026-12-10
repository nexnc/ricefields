# ░▒▓ SHELL ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  makes fish a valid login shell (user config is in modules/home/shell)
# owns     programs.fish.enable
# debug    grep fish /etc/shells
# ──────────────────────────────────────────────────────────────

_: {
  programs.fish.enable = true;
}
