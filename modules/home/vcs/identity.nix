# ░▒▓ IDENTITY ▓▒░ ─────────────────────────────────────────────
# scope    USER
# concern  WHO you are to git/jj; defined once, read by git.nix and jujutsu.nix
# owns     options.identity.{name,email,signingKey}
# debug    just where home-manager.users.nexnc.identity.email
# ──────────────────────────────────────────────────────────────

{ lib, osConfig, ... }:
{
  options.identity = {
    name = lib.mkOption {
      type = lib.types.str;
      default = osConfig.user.name;
      description = "Name used for commits.";
    };
    email = lib.mkOption {
      type = lib.types.str;
      default = "git@nexnc.com";
      description = "Email used for commits.";
    };
    signingKey = lib.mkOption {
      type = lib.types.str;
      default = "0xDC9F9D4EAA4F9406"; # [S] subkey
      description = "GPG key id used to sign commits and tags.";
    };
  };
}
