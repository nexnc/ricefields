# ░▒▓ SECURITY ▓▒░ ─────────────────────────────────────────────
# scope    USER
# concern  user-side keys, secrets, keepassxc, ente-auth and ente-desktop; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./gpg.nix
    ./ssh.nix
    ./keyring.nix
    ./keepassxc.nix
    ./ente.nix
  ];
}
