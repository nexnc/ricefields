# ░▒▓ NETWORK-TOOLS ▓▒░ ────────────────────────────────────────
# scope    USER
# concern  network inspection and VPN tooling
# owns     whois · wireguard-tools · bandwhich
# debug    sudo bandwhich
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    whois
    wireguard-tools
    bandwhich
  ];

  programs.fish.shellAbbrs.net = "sudo bandwhich";
}
