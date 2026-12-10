# ░▒▓ LAZYGIT ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  lazygit TUI (colours come from stylix)
# owns     programs.lazygit · lg/gg abbreviations
# debug    lazygit --debug
# ──────────────────────────────────────────────────────────────

_: {
  programs.lazygit = {
    enable = true;
    settings = {
      gui = {
        nerdFontsVersion = "3";
        sidePanelWidth = 0.3;
        showCommandLog = false;
      };
      git.pagers = [
        {
          colorArg = "always";
          pager = "delta --dark --paging=always";
        }
      ];
    };
  };

  programs.fish.shellAbbrs = {
    lg = "lazygit";
    gg = "lazygit";
  };
}
