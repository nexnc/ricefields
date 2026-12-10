# ░▒▓ JUJUTSU ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  jj (git-colocated), lazyjj, difftastic, and the jj abbreviations
# owns     programs.jujutsu · lazyjj config
# debug    jj config list · jj diff --tool difft
# ──────────────────────────────────────────────────────────────

{ config, pkgs, ... }:
let
  id = config.identity;
in
{
  home.packages = with pkgs; [
    lazyjj
    difftastic
  ];

  programs.jujutsu = {
    enable = true;
    # https://jj-vcs.github.io/jj/latest/config/
    settings = {
      user = { inherit (id) name email; };
      signing = {
        behavior = "force";
        backend = "gpg";
        key = id.signingKey;
      };
      ui = {
        default-command = "log";
        diff-formatter = ":color-words";
        editor = "nvim";
        pager = "less -FRX";
        show-cryptographic-signatures = true;
      };
      # WHY: the old `diff.tool`/`tools.difft` keys are not jj settings.
      # Use difftastic on demand: `jj diff --tool difft`.
      merge-tools.difft = {
        program = "difft";
        diff-args = [ "--color=always" "$left" "$right" ];
      };
      git.colocate = true;
    };
  };

  # https://github.com/pedro-beirao/lazyjj
  xdg.configFile."lazyjj/config.toml".text = ''
    [theme]
    highlight_color = "cyan"
  '';

  programs.fish.shellAbbrs = {
    jjs = "jj status";
    jjsi = "jj split -i";
    jjl = "jj log";
    jjdf = "jj diff";
    jjd = "jj describe -m";
    jjn = "jj new";
    jjf = "jj git fetch --remote origin";
    jju = "jj undo";
    # primary: use after `jj split -i` (@ is empty, safe to abandon)
    jjp = "jj abandon @ && jj bookmark set main -r @- && jj git push --remote origin -b main";
    # reference only: use when @ has real described changes and no split was done
    jjpp = "jj bookmark set main -r @ && jj git push --remote origin -b main";
  };
}
