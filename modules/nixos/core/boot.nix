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
      timeout = 3;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [ "quiet" "splash" "noresume"];
    consoleLogLevel = 3;
  };
}
