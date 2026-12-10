# ░▒▓ PACKAGES ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  the tiny set of tools that must exist for root and recovery
# owns     environment.systemPackages (baseline only)
# debug    which -a git
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wget
    curl
    # WHY: `sudo nixos-rebuild --flake` runs as root and needs git for a git-tracked flake.
    git
    ncurses
    which
  ];
}
