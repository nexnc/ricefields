# ░▒▓ CORE ▓▒░ ─────────────────────────────────────────────────
# scope    SYSTEM
# concern  baseline every host needs; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./boot.nix
    ./memory.nix
    ./nix-settings.nix
    ./nixpkgs.nix
    ./locale.nix
    ./keyboard.nix
    ./packages.nix
    ./shell.nix
    ./users.nix
    ./home-manager.nix
    ./sops.nix
    ./state-version.nix
  ];
}
