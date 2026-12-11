# ░▒▓ TOOLS ▓▒░ ────────────────────────────────────────────────
# scope    USER
# concern  terminal utilities by domain; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./file-tools.nix
    ./filen-cli.nix
    ./network-tools.nix
    ./device-tools.nix
    ./yazi.nix
    ./zellij.nix
  ];
}
