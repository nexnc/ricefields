# ░▒▓ MKHOST ▓▒░ ───────────────────────────────────────────────
# scope    FLAKE
# concern  one constructor so every host is assembled identically
# owns     nixosSystem arguments · always-on flake modules
# debug    nix eval .#nixosConfigurations.<host>.config.networking.hostName
# ──────────────────────────────────────────────────────────────

{ inputs }:
{
  hostname,
  system ? "x86_64-linux",
  modules ? [ ],
}:
inputs.nixpkgs.lib.nixosSystem {
  inherit system;
  specialArgs = { inherit inputs; };
  modules = [
    inputs.home-manager.nixosModules.home-manager
    inputs.sops-nix.nixosModules.sops
    inputs.stylix.nixosModules.stylix
    inputs.niri.nixosModules.niri
    { networking.hostName = hostname; }
  ] ++ modules;
}
