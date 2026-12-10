# ░▒▓ CONTAINERS ▓▒░ ───────────────────────────────────────────
# scope    HOST
# concern  OCI containers run by podman; one file per container
# owns     virtualisation.oci-containers
# debug    podman ps -a · journalctl -u podman-<name>
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./portainer.nix
    ./cloudflared.nix
  ];

  virtualisation.oci-containers.backend = "podman";
}
