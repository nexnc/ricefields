# ░▒▓ FIREWALL ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  ports opened on every interface; module-specific rules live with their module
# owns     networking.firewall
# debug    sudo nft list ruleset · ss -tlnp
# ──────────────────────────────────────────────────────────────

_: {
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      # ports
    ];
    allowedUDPPorts = [
      # ports
    ];
    allowedTCPPortRanges = [ ];
    allowedUDPPortRanges = [ ];
  };
}
