# ░▒▓ PRIVILEGE ▓▒░ ────────────────────────────────────────────
# scope    SYSTEM
# concern  who may become root: sudo and polkit
# owns     security.sudo · security.polkit
# debug    sudo -l · pkaction
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  security = {
    sudo.wheelNeedsPassword = true;
    polkit.enable = true;
  };

  environment.systemPackages = [ pkgs.polkit_gnome ];
}
