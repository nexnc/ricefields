# ░▒▓ SYNCTHING ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern  Peer-to-peer E2EE file sync (NixOS <-> Android) for KeePassXC vault & 3-way backup
# owns     services.syncthing (systemd user service), local GUI on http://127.0.0.1:8384
# debug    systemctl --user status syncthing.service | journalctl --user -u syncthing.service -f
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    syncthing # CLI access (optional; services.syncthing also provides the binary)
  ];

  services.syncthing = {
    enable = true;
    guiAddress = "127.0.0.1:8384";
    overrideDevices = false;
    overrideFolders = false;
  };
}
