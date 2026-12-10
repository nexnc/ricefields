# ░▒▓ DESKTOP ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  graphical session plumbing; importing this IS the "desktop" switch
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./niri.nix
    ./portals.nix
    ./session.nix
    ./greeter.nix
    ./shell.nix
    ./file-manager.nix
    ./fonts.nix
    ./stylix.nix
  ];
}
