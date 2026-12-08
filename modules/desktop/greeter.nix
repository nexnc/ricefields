{ config, lib, ... }:

lib.mkIf config.profile.desktop {
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/${config.user.name}";
  };

  systemd.services.greetd.serviceConfig.Type = lib.mkForce "simple";

  systemd.services."home-manager-${config.user.name}" = {
    before = lib.mkForce [ ];
    wantedBy = [ "multi-user.target" ];
  };
}
