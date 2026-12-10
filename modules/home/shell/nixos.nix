# ░▒▓ NIXOS-SHELL ▓▒░ ──────────────────────────────────────────
# scope    USER
# concern  shell shortcuts for managing THIS flake, and the nix-init helper
# owns     abbreviations (rebuild, config shortcuts) · function nix-init
# debug    type nix-init · abbr --show | rg nix
# ──────────────────────────────────────────────────────────────

{ osConfig, ... }:
let
  flakePath = "/etc/nixos";
  host = osConfig.networking.hostName;
in
{
  programs.fish = {
    shellAbbrs = {
      flakeupdate = "sudo nix flake update --flake ${flakePath}";
      systemupdate = "sudo nixos-rebuild switch --flake ${flakePath}#${host}";
      nixupdate = "sudo nixos-rebuild switch --flake ${flakePath}#${host}";

      nixconfig = "nvim ${flakePath}/hosts/${host}/default.nix";
      homeconfig = "nvim ${flakePath}/hosts/${host}/home.nix";
      fishconfig = "nvim ${flakePath}/modules/home/shell/fish.nix";
      niriconfig = "nvim ${flakePath}/modules/home/desktop/niri/binds.nix";
      flakeconfig = "nvim ${flakePath}/flake.nix";
    };

    functions.nix-init = ''
      set -l env_type $argv[1]
      if test -z "$env_type"
        echo "Usage: nix-init [rust|cpp|python]"
        return 1
      end

      if test -e flake.nix
        echo "flake.nix already exists, aborting" >&2
        return 1
      end

      # copy the template from this flake (templates/<name>)
      nix flake init -t "path:${flakePath}#$env_type"
      or return 1

      # in a git repo, flakes only see tracked files
      set -l in_git false
      git rev-parse --is-inside-work-tree >/dev/null 2>&1
      and set in_git true
      test $in_git = true; and git add -N flake.nix .envrc

      nix flake lock
      test $in_git = true; and git add -N flake.lock
      direnv allow

      # keep local direnv files out of git
      for p in .direnv/ .envrc
        grep -qxF $p .gitignore 2>/dev/null; or echo $p >> .gitignore
      end

      echo "Initialized $env_type environment (flake.nix, flake.lock, .envrc)."
    '';
  };
}
