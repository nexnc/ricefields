# ░▒▓ GIT ▓▒░ ──────────────────────────────────────────────────
# scope    USER
# concern  git itself and delta as its pager
# owns     programs.git · programs.delta · git abbreviations
# debug    git config --show-origin --list
# ──────────────────────────────────────────────────────────────

{ config, ... }:
let
  id = config.identity;
in
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        inherit (id) name email;
        signingKey = id.signingKey;
      };
      commit.gpgsign = true;
      tag.gpgsign = true;
      init.defaultBranch = "main";
      pull.rebase = true;
      color.ui = "auto";
      core.editor = "nvim";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.fish.shellAbbrs = {
    gst = "git status";
    gd = "git diff";
    gl = "git log --oneline";
  };
}
