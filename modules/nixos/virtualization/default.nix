# ░▒▓ VIRTUALIZATION ▓▒░ ───────────────────────────────────────
# scope    SYSTEM
# concern  aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./podman.nix
    ./libvirt.nix
    ./waydroid.nix
  ];
}
