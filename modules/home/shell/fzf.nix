# ░▒▓ FZF ▓▒░ ──────────────────────────────────────────────────
# scope    USER
# concern  fuzzy finder (colours come from stylix)
# owns     programs.fzf
# debug    fzf --version
# ──────────────────────────────────────────────────────────────

_: {
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };
}
