# ░▒▓ MEDIA ▓▒░ ────────────────────────────────────────────────
# scope    USER
# concern  audio and video; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./mpv.nix
    ./mpd.nix
    ./rmpc.nix
    ./tools.nix
  ];
}
