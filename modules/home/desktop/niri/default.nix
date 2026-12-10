# ░▒▓ NIRI-USER ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern  niri configuration: split by topic (monitors: hosts/<host>/monitors.nix)
# owns     programs.niri.settings
# debug    niri validate · just where home-manager.users.nexnc.programs.niri.settings.binds
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./layout.nix
    ./startup.nix
    ./binds.nix
  ];

  programs.niri.settings.hotkey-overlay.skip-at-startup = true;
}
