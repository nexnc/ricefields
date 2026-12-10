# ░▒▓ USERS ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  accounts, groups, passwords (hashes come from sops)
# owns     options.user · users.users · users.mutableUsers
# debug    id <user> · just where users.users.nexnc.extraGroups
# ──────────────────────────────────────────────────────────────

{ config, lib, pkgs, ... }:
let
  inherit (config.user) name;
in
{
  options.user = {
    name = lib.mkOption {
      type = lib.types.str;
      default = "nexnc";
      description = "Primary user account name";
    };
    fullName = lib.mkOption {
      type = lib.types.str;
      default = "User";
      description = "Full name of the primary user";
    };
  };

  config = {
    users.mutableUsers = false;

    users.users.${name} = {
      isNormalUser = true;
      description = config.user.fullName;
      shell = pkgs.fish;
      hashedPasswordFile = lib.mkIf (config.sops.secrets ? password)
        config.sops.secrets.password.path;
      # Base groups only. Feature modules add their own (i2c, libvirtd, ...).
      extraGroups = [ "wheel" "networkmanager" "video" "audio" "render" ];
    };

    users.users.root.hashedPasswordFile = lib.mkIf (config.sops.secrets ? root_password)
      config.sops.secrets.root_password.path;
  };
}
