# ░▒▓ ZOXIDE ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  smarter cd
# owns     programs.zoxide · cd → z abbreviation
# debug    zoxide query -ls
# ──────────────────────────────────────────────────────────────

_: {
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fish.shellAbbrs.cd = "z";
}
