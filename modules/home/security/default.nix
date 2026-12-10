# ░▒▓ SECURITY ▓▒░ ─────────────────────────────────────────────
# scope    USER
# concern  user-side keys and secrets; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./gpg.nix
    ./ssh.nix
    ./keyring.nix
  ];
}
