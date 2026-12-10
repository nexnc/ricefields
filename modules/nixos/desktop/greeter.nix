# ░▒▓ GREETER ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  login screen (dux-greeter on greetd, running niri)
# owns     services.displayManager.dux-greeter · greetd unit tweaks
# debug    journalctl -u greetd -b · systemctl status greetd
# ──────────────────────────────────────────────────────────────

{ config, lib, ... }:
{
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/${config.user.name}";
  };

  # HACK: carried over from the old config. greetd must not wait on
  # home-manager activation. Record the exact failure this fixes.
  systemd.services.greetd.serviceConfig.Type = lib.mkForce "simple";
  systemd.services."home-manager-${config.user.name}" = {
    before = lib.mkForce [ ];
    wantedBy = [ "multi-user.target" ];
  };
}
