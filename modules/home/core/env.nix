# ░▒▓ ENV ▓▒░ ──────────────────────────────────────────────────
# scope    USER
# concern  default editor and terminal (app-specific variables live with the app)
# owns     home.sessionVariables (EDITOR, VISUAL, SUDO_EDITOR, TERMINAL)
# debug    env | rg '^(EDITOR|VISUAL|TERMINAL)='
# ──────────────────────────────────────────────────────────────

_: {
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    SUDO_EDITOR = "nvim";
    TERMINAL = "foot";
  };
}
