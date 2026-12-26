# ░▒▓ PROTON ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  Proton Drive CLI, Proton CLI, instant Vault backup & daily Cloud backup
# owns     home.packages (proton-drive-cli, proton-cli), systemd.user.services.{vault,cloud}-proton-sync, systemd.user.timers.cloud-proton-sync
# debug    systemctl --user status vault-proton-sync cloud-proton-sync.timer && journalctl --user -u vault-proton-sync -u cloud-proton-sync -n 20 --no-pager
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:

let
  vaultDir = "/home/nexnc/Cloud/Vault";
  cloudDir = "/home/nexnc/Cloud";

  vaultSyncScript = pkgs.writeShellScript "sync-vault-to-proton" ''
    set -euo pipefail

    WATCH_DIR="${vaultDir}"
    PROTON_DRIVE="${pkgs.proton-drive-cli}/bin/proton-drive"

    echo "Watching $WATCH_DIR for changes..."

    ${pkgs.inotify-tools}/bin/inotifywait -m -r \
      -e modify,create,delete,move \
      --exclude '(\.tmp$|\.swp$|\.lock$|~$)' \
      "$WATCH_DIR" | while read -r _dir _event _file; do
        # Debounce: wait 5 seconds and drain any burst of extra events (e.g., KeePassXC atomic saves)
        sleep 5
        while read -r -t 1 _ _; do :; done

        echo "Change detected — uploading Vault to Proton Drive..."
        "$PROTON_DRIVE" filesystem upload "$WATCH_DIR" /my-files \
          --file-conflict-strategy create-new-revision \
          --folder-conflict-strategy merge \
          < /dev/null || \
          echo "Upload failed (will retry on next change)."
      done
  '';
in
{
  home.packages = with pkgs; [
    proton-drive-cli
    proton-cli
  ];

  systemd.user.services.vault-proton-sync = {
    Unit = {
      Description = "Auto-upload ~/Cloud/Vault to Proton Drive on change";
      After = [ "network-online.target" ];
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
    Service = {
      ExecStart = "${vaultSyncScript}";
      Restart = "on-failure";
      RestartSec = 10;
    };
  };

  systemd.user.services.cloud-proton-sync = {
    Unit = {
      Description = "Daily backup of ~/Cloud to Proton Drive";
      After = [ "network-online.target" ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${pkgs.proton-drive-cli}/bin/proton-drive filesystem upload ${cloudDir} /my-files --file-conflict-strategy create-new-revision --folder-conflict-strategy merge";
    };
  };

  systemd.user.timers.cloud-proton-sync = {
    Unit = {
      Description = "Run daily ~/Cloud backup to Proton Drive";
    };
    Timer = {
      OnCalendar = "daily";
      Persistent = true;
    };
    Install = {
      WantedBy = [ "timers.target" ];
    };
  };
}
