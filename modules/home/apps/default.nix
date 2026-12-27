# ░▒▓ APPS ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  end-user GUI applications; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./browser.nix
    ./gaming.nix
    ./creative.nix
    ./utilities.nix
    ./helium.nix
    ./filen.nix
    ./proton.nix
    ./syncthing.nix
    ./rclone.nix
  ];
}
