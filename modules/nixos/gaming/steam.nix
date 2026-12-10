# ░▒▓ STEAM ▓▒░ ────────────────────────────────────────────────
# scope    SYSTEM
# concern  Steam client and its firewall needs
# owns     programs.steam
# debug    steam -console
# ──────────────────────────────────────────────────────────────

_: {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
  };
}
