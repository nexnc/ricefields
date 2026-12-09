{ config, lib, pkgs, ... }:

let
  cfg = config.programs.dms;
in
{
  options.programs.dms = {
    enable = lib.mkEnableOption "Dux Modular Shell";

    package = lib.mkPackageOption pkgs "dux-shell" { };

    autostart = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Run dms as a systemd user service with the graphical session.";
    };

    extraPackages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [
        pkgs.bash
        pkgs.niri
        pkgs.flatpak
      ];
      description = "Extra packages dms needs on its PATH.";
    };
  };

  config = lib.mkMerge [
    { programs.dms.enable = lib.mkDefault config.profile.desktop; }

    (lib.mkIf cfg.enable {
      environment.systemPackages = [ cfg.package pkgs.quickshell ] ++ cfg.extraPackages;

      networking.networkmanager.enable = lib.mkDefault true;
      services.upower.enable = lib.mkDefault true;
      services.power-profiles-daemon.enable = lib.mkDefault true;

      systemd.user.services.dms = lib.mkIf cfg.autostart {
        description = "Dux Modular Shell";
        wantedBy = [ "graphical-session.target" ];
        partOf = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        path = [ pkgs.quickshell ] ++ cfg.extraPackages;
        serviceConfig = {
          ExecStart = "${cfg.package}/bin/dms run --session";
          Restart = "on-failure";
          RestartSec = 2;
        };
      };
    })
  ];
}

