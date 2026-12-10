# ░▒▓ GAMING ▓▒░ ───────────────────────────────────────────────
# scope    SYSTEM
# concern  aggregator only (user-side launchers are in modules/home/apps/gaming.nix)
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [ ./steam.nix ];
}
