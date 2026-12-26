# ░▒▓ SHARING ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  local network file sharing, phone-desktop sync & firewall rules
# owns     valent (via kdeconnect protocol), localsend, ports 1714-1764 & 53317
# debug    ss -tulnp | grep -E '171[4-9]|53317'; sudo nft list ruleset | grep -E '1714|53317'
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  # Handles package + autostart + firewall ports 1714-1764 automatically
  programs.kdeconnect = {
    enable = true;
    package = pkgs.valent; # Remove this line to switch to full kdeconnect-kde
  };

  # Handles package + firewall port 53317 automatically
  programs.localsend = {
    enable = true;
    openFirewall = true;
  };
}
