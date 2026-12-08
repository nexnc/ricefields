{ ... }:
{
  security.rtkit.enable = true;

  systemd.user.services.wireplumber.unitConfig.ConditionUser = "!dms-greeter";
  systemd.user.services.pipewire.unitConfig.ConditionUser = "!dms-greeter";
  systemd.user.services.pipewire-pulse.unitConfig.ConditionUser = "!dms-greeter";

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
    wireplumber.enable = true;
  };
}
