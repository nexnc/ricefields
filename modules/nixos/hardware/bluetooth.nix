# ░▒▓ BLUETOOTH ▓▒░ ────────────────────────────────────────────
# scope    SYSTEM
# concern  bluetooth stack and its GUI manager
# owns     hardware.bluetooth · services.blueman
# debug    bluetoothctl show · journalctl -u bluetooth
# ──────────────────────────────────────────────────────────────

_: {
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings.General = {
      Experimental = true;
      Enable = "Source,Sink,Media,Socket";
    };
  };

  services.blueman.enable = true;
}
