# ░▒▓ HOME-MANAGER ▓▒░ ─────────────────────────────────────────
# scope    SYSTEM ⇄ USER bridge
# concern  how home-manager plugs into NixOS; NO user config belongs here
# owns     home-manager.{useGlobalPkgs,useUserPackages,extraSpecialArgs}
# debug    systemctl status home-manager-<user> · journalctl -u home-manager-<user>
# ──────────────────────────────────────────────────────────────

{ inputs, ... }:
{
  home-manager = {
    useGlobalPkgs = true; # one nixpkgs evaluation, shared with the system
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs; };
  };
}
