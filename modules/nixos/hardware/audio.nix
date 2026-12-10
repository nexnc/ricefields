# ░▒▓ AUDIO ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  sound server only
# owns     services.pipewire · security.rtkit
# debug    wpctl status · systemctl --user status pipewire
# ──────────────────────────────────────────────────────────────

_: {
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # HACK: the greeter's service user must not start its own audio stack.
  # (Carried over; add the exact symptom here when you next see it.)
  systemd.user.services = {
    wireplumber.unitConfig.ConditionUser = "!dms-greeter";
    pipewire.unitConfig.ConditionUser = "!dms-greeter";
    pipewire-pulse.unitConfig.ConditionUser = "!dms-greeter";
  };
}
