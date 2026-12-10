# ░▒▓ GPG ▓▒░ ──────────────────────────────────────────────────
# scope    USER
# concern  gpg-agent (also the SSH agent) and Sequoia tooling
# owns     services.gpg-agent · sequoia · gpg-tui
# debug    gpg-connect-agent /bye · echo $SSH_AUTH_SOCK · ssh-add -L
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    sequoia-sq
    sequoia-chameleon-gnupg
    gpg-tui
  ];

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-gnome3;
    defaultCacheTtl = 28800;
    maxCacheTtl = 43200;
    # [A] subkeys serve SSH; home-manager exports SSH_AUTH_SOCK for fish itself.
    enableSshSupport = true;
    defaultCacheTtlSsh = 28800;
    maxCacheTtlSsh = 43200;
  };
}
