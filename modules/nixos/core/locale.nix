# ░▒▓ LOCALE ▓▒░ ───────────────────────────────────────────────
# scope    SYSTEM
# concern  time zone, language, regional formats
# owns     time.timeZone · i18n
# debug    timedatectl · locale
# ──────────────────────────────────────────────────────────────

{ lib, ... }:
{
  # mkDefault: a host in another zone can just set time.timeZone.
  time.timeZone = lib.mkDefault "Asia/Kolkata";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_TIME = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
    };
    supportedLocales = [
      "en_US.UTF-8/UTF-8"
    ];
  };
}
