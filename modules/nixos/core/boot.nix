# ░▒▓ BOOT ▓▒░ ─────────────────────────────────────────────────
# scope    SYSTEM
# concern  bootloader and kernel selection
# owns     boot.loader · boot.kernelPackages · boot.kernelParams
# debug    bootctl status · uname -r · cat /proc/cmdline
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
        consoleMode = "max";
      };
      efi.canTouchEfiVariables = true;
      # NOTE: 0 hides the menu; hold a key at power-on to reach older generations.
      timeout = 0;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    # NOTE: fsck.mode=skip trades boot speed for no automatic disk repair.
    kernelParams = [ "quiet" "splash" "noresume" "fsck.mode=skip" ];
    consoleLogLevel = 3;
  };
}
