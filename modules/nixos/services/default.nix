# ░▒▓ SERVICES ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./flatpak.nix
    ./printing.nix
    ./storage.nix
    ./sharing.nix
  ];
}
