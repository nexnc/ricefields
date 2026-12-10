# ░▒▓ RMPC ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  terminal MPD client
# owns     programs.rmpc · music abbreviation
# debug    rmpc --help
# ──────────────────────────────────────────────────────────────

_: {
  programs.rmpc.enable = true;
  programs.fish.shellAbbrs.music = "rmpc";
}
