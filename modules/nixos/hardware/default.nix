# ░▒▓ HARDWARE ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  vendor-neutral hardware; GPU modules are imported individually by hosts
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./i2c.nix
    ./power.nix
  ];
}
