# ░▒▓ NIXPKGS ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  package-set policy; home-manager reuses this set (useGlobalPkgs)
# owns     nixpkgs.config
# debug    nix eval .#nixosConfigurations.raven.config.nixpkgs.config
# ──────────────────────────────────────────────────────────────

_: {
  nixpkgs.config.allowUnfree = true;
}
