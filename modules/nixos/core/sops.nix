# ░▒▓ SOPS ▓▒░ ─────────────────────────────────────────────────
# scope    SYSTEM
# concern  secrets that EVERY host needs (user passwords)
# owns     sops.age · sops.secrets.{password,root_password}
# debug    ls -l /run/secrets /run/secrets-for-users · journalctl -b | grep sops
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.age ];

  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    defaultSopsFile = ../../../secrets/user-password.yaml;

    secrets.password.neededForUsers = true;
    secrets.root_password.neededForUsers = true;
  };
}
