# ░▒▓ DIRENV ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  per-directory environments (`use flake`)
# owns     programs.direnv
# debug    direnv status
# ──────────────────────────────────────────────────────────────

_: {
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
