# ░▒▓ NETWORK ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./networking.nix
    ./firewall.nix
    ./ssh.nix
  ];
}
