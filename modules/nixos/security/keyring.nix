# ░▒▓ KEYRING ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  the ONE secret-service provider (gnome-keyring), unlocked at login
# owns     services.gnome.gnome-keyring · pam greetd unlock
# debug    busctl --user list | grep secrets · secret-tool search --all x y
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  services.gnome.gcr-ssh-agent.enable = false;

  environment.systemPackages = [ pkgs.libsecret ];
}
