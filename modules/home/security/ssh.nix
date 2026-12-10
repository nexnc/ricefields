# ░▒▓ SSH-CLIENT ▓▒░ ───────────────────────────────────────────
# scope    USER
# concern  the SSH *client* (server is modules/nixos/network/ssh.nix)
# owns     programs.ssh
# debug    ssh -G github.com · ssh -vT git@github.com
# ──────────────────────────────────────────────────────────────

{ lib, ... }:
let
  gitHosts = [ "gitlab.com" "github.com" "codeberg.org" ];
in
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings =
      {
        "*".addKeysToAgent = "yes";
      }
      // lib.genAttrs gitHosts (host: {
        hostname = host;
        user = "git";
        identityFile = "~/.ssh/git.pub";
      });
  };
}
