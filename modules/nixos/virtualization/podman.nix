# ░▒▓ PODMAN ▓▒░ ───────────────────────────────────────────────
# scope    SYSTEM
# concern  container runtime and its CLI tooling
# owns     virtualisation.podman · virtualisation.containers
# debug    podman info · podman-tui
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  environment.systemPackages = with pkgs; [
    podman-tui
    podman-compose
    slirp4netns
    fuse-overlayfs
  ];
}
