# ░▒▓ NETWORKING ▓▒░ ───────────────────────────────────────────
# scope    SYSTEM
# concern  connectivity and DNS (no firewall, no ssh)
# owns     networking.networkmanager · networking.nameservers
# debug    nmcli · resolvectl status
# ──────────────────────────────────────────────────────────────

_: {
  networking = {
    networkmanager.enable = true;
    nameservers = [ "1.0.0.1" "8.8.8.8" ];
  };

  # WHY: wait-online blocks boot for seconds and nothing here needs it.
  systemd.services.NetworkManager-wait-online.enable = false;
}
