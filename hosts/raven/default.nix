# ░▒▓ RAVEN ▓▒░ ────────────────────────────────────────────────
# scope    HOST
# concern  composition only: which modules raven uses, and its options
# owns     imports · host-level option values
# debug    just build · just diff · just where <option>
# ──────────────────────────────────────────────────────────────

{
  imports = [
    # ── machine facts (this host only)
    ./hardware-configuration.nix
    ./storage.nix
    ./monitors.nix
    ./containers
    ./ai
    ./home.nix
    ./vm.nix

    # ── system scope (modules/nixos)
    ../../modules/nixos/core
    ../../modules/nixos/network
    ../../modules/nixos/hardware
    ../../modules/nixos/hardware/gpu-amd.nix
    ../../modules/nixos/security
    ../../modules/nixos/services
    ../../modules/nixos/virtualization
    ../../modules/nixos/desktop
    ../../modules/nixos/gaming
  ];

  profile.theme = "eldritch";
}
