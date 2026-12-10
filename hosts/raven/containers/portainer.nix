# ░▒▓ PORTAINER ▓▒░ ────────────────────────────────────────────
# scope    HOST
# concern  Portainer web UI for podman
# owns     containers.portainer · its systemd ordering
# debug    journalctl -u podman-portainer · https://localhost:9443
# ──────────────────────────────────────────────────────────────

{ lib, ... }:
{
  virtualisation.oci-containers.containers.portainer = {
    image = "portainer/portainer-ce:latest";
    autoStart = true;
    ports = [
      "9000:9000" # HTTP web UI
      "9443:9443" # HTTPS web UI
    ];
    volumes = [
      "portainer_data:/data"
      "/run/podman/podman.sock:/var/run/docker.sock:ro"
    ];
    extraOptions = [
      # NOTE: privileged + podman socket == root-equivalent for anyone who reaches the UI.
      "--privileged"
      "--pull=missing" # no registry polling on boot
    ];
  };

  # HACK: start after the desktop so login is not delayed by container startup.
  systemd.services.podman-portainer = {
    after = [ "graphical.target" ];
    wantedBy = lib.mkForce [ "graphical.target" ];
  };
}
