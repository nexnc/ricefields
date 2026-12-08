{ config, lib, ... }:

lib.mkIf config.profile.desktop {
  services.displayManager.dms-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/${config.user.name}";
  };
}
