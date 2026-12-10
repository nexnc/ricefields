# ░▒▓ HOSTS ▓▒░ ────────────────────────────────────────────────
# scope    FLAKE
# concern  the list of machines; one line per host
# owns     flake.nixosConfigurations
# debug    nix eval .#nixosConfigurations --apply builtins.attrNames
# ──────────────────────────────────────────────────────────────

{ inputs, ... }:
let
  mkHost = import ../lib/mkHost.nix { inherit inputs; };
in
{
  flake.nixosConfigurations = {
    raven = mkHost {
      hostname = "raven";
      modules = [ ../hosts/raven ];
    };
  };
}
