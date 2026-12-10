# ░▒▓ FISH ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  fish itself; abbreviations live next to the tool they abbreviate
# owns     programs.fish.enable · greeting
# debug    just where home-manager.users.nexnc.programs.fish.shellAbbrs
# ──────────────────────────────────────────────────────────────

_: {
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting ""
    '';
  };
}
