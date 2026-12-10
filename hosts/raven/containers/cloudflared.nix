# ░▒▓ CLOUDFLARED ▓▒░ ──────────────────────────────────────────
# scope    HOST
# concern  Cloudflare tunnel: its secret AND its container
# owns     sops.secrets.cloudflared-token · containers.cloudflared
# debug    journalctl -u podman-cloudflared · ls -l /run/secrets/cloudflared-token
# ──────────────────────────────────────────────────────────────

{ config, lib, ... }:
{
  sops.secrets."cloudflared-token" = {
    sopsFile = ../../../secrets/cloudflared.yaml;
    mode = "0444";
  };

  virtualisation.oci-containers.containers.cloudflared = {
    image = "cloudflare/cloudflared:latest";
    autoStart = true;
    volumes = [
      "${config.sops.secrets."cloudflared-token".path}:/etc/cloudflared/token:ro"
    ];
    extraOptions = [ "--network=host" ];
    cmd = [
      "tunnel"
      "--no-autoupdate"
      "run"
      "--token-file"
      "/etc/cloudflared/token"
      "--icmpv4-src"
      "0.0.0.0"
      "--icmpv6-src"
      "::"
    ];
  };

  # HACK: start after the desktop so login is not delayed by container startup.
  systemd.services.podman-cloudflared = {
    after = [ "graphical.target" ];
    wantedBy = lib.mkForce [ "graphical.target" ];
  };
}
