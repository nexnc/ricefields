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
      56000 # TODO: document what uses this
      25565 # Minecraft (Java)
    ];
    allowedUDPPorts = [
      56000 # TODO: document what uses this
      19132 # Minecraft (Bedrock)
    ];
    # KDE Connect / Valent
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
    allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];
  };
}
