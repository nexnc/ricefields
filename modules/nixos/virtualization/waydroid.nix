# ░▒▓ WAYDROID ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  Android container runtime for native mobile apps
# owns     virtualisation.waydroid, waydroid-container service, wl-clipboard
# debug    sudo waydroid status · journalctl -u waydroid-container -b
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };

  environment.systemPackages = with pkgs; [
  ];
}
