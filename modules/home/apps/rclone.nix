# ░▒▓ RCLONE ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  Encrypted Infomaniak kDrive sync & backup via rclone crypt
# owns     vault-kdrive-sync.service, cloud-kdrive-backup.{service,timer}
# debug    journalctl --user -u vault-kdrive-sync.service -f
# ──────────────────────────────────────────────────────────────

{ config, pkgs, ... }:

let
  vaultDir = "${config.home.homeDirectory}/Cloud/Vault";
  cloudDir = "${config.home.homeDirectory}/Cloud";
  remoteName = "kDrive-crypt";

  vaultSyncScript = pkgs.writeShellScript "kdrive-vault-sync" ''
    set -euo pipefail

    WATCH_DIR="${vaultDir}"
    REMOTE="${remoteName}:Vault"
    RCLONE="${pkgs.rclone}/bin/rclone"
    INOTIFY="${pkgs.inotify-tools}/bin/inotifywait"

    # Initial catch-up copy on service start
    "$RCLONE" copy "$WATCH_DIR" "$REMOTE" \
      --fast-list \
      --transfers=4 \
      --checkers=8 \
      --retries=3 \
      --low-level-retries=10

    echo "Watching $WATCH_DIR for changes..."
    while true; do
      "$INOTIFY" -r -e close_write,moved_to,create,delete "$WATCH_DIR" >/dev/null 2>&1 || true

      # Debounce: wait 5s so multi-file saves (e.g. KeePassXC atomic writes) batch into one upload
      sleep 5

      "$RCLONE" copy "$WATCH_DIR" "$REMOTE" \
        --fast-list \
        --transfers=4 \
        --checkers=8 \
        --retries=3 \
        --low-level-retries=10 \
        || echo "Sync failed; will retry on next change."
    done
  '';

  cloudBackupScript = pkgs.writeShellScript "kdrive-cloud-backup" ''
    set -euo pipefail

    "${pkgs.rclone}/bin/rclone" copy "${cloudDir}" "${remoteName}:Cloud" \
      --fast-list \
      --transfers=4 \
      --checkers=8 \
      --retries=3 \
      --low-level-retries=10 \
      --exclude ".git/**" \
      --exclude "node_modules/**" \
      --exclude "*.tmp"
  '';
in
{
  home.packages = with pkgs; [
    rclone
    inotify-tools
  ];

  # 1. Instant Vault/ sync daemon
  systemd.user.services.vault-kdrive-sync = {
    Unit = {
      Description = "Instant encrypted Vault/ sync to Infomaniak kDrive via rclone crypt";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };
    Service = {
      Type = "simple";
      ExecStart = "${vaultSyncScript}";
      Restart = "on-failure";
      RestartSec = "15s";
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  # 2. Daily full Cloud/ backup service + timer
  systemd.user.services.cloud-kdrive-backup = {
    Unit = {
      Description = "Daily encrypted Cloud/ backup to Infomaniak kDrive via rclone crypt";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${cloudBackupScript}";
    };
  };

  systemd.user.timers.cloud-kdrive-backup = {
    Unit = {
      Description = "Timer for daily encrypted Cloud/ backup to kDrive";
    };
    Timer = {
      OnCalendar = "daily";
      RandomizedDelaySec = "15m";
      Persistent = true;
    };
    Install = {
      WantedBy = [ "timers.target" ];
    };
  };
}
