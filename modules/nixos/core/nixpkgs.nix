# ░▒▓ NIXPKGS ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  package-set policy; home-manager reuses this set (useGlobalPkgs)
# owns     nixpkgs.config
# debug    nix eval .#nixosConfigurations.raven.config.nixpkgs.config
# ──────────────────────────────────────────────────────────────

{ lib, ... }:
{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "open-webui"
      "steam"
      "steam-unwrapped"
      "steam-run"
    ];
}
