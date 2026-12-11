# ░▒▓ FILEN-CLI ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern  encrypted cloud sync & active FUSE mount (~/Filen)
# owns     filen-cli · rclone · filen-sync · filen-mount
# debug    journalctl --user -u filen-sync -u filen-mount -f
# ──────────────────────────────────────────────────────────────

{ config, pkgs, ... }:
let
  homeDir = config.home.homeDirectory;
  mountPoint = "${homeDir}/Filen";
  webdavHost = "127.0.0.1";
  webdavPort = "4000";
  webdavUser = "nexnc";
  webdavPass = "filen-local-webdav";
in
{
  home.packages = with pkgs; [
    filen-cli
    rclone
    fuse3
  ];

  xdg.configFile."filen-cli/syncPairs.json".text = builtins.toJSON [
    {
      local = "${homeDir}/Cloud";
      remote = "/Cloud";
      syncMode = "localBackup";
      excludeDotFiles = true;
    }
    {
      local = "${homeDir}/Music";
      remote = "/Music";
      syncMode = "localBackup";
      excludeDotFiles = true;
    }
    {
      local = "${homeDir}/Academics";
      remote = "/Academics";
      syncMode = "twoWay";
      excludeDotFiles = true;
    }
  ];

  systemd.user.services.filen-sync = {
    Unit = {
      Description = "Filen CLI Continuous Sync";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };

    Service = {
      Type = "simple";
      Environment = [
        "HOME=${homeDir}"
        "NODE_OPTIONS=--no-deprecation"
      ];
      ExecStart = "${pkgs.filen-cli}/bin/filen sync --continuous";
      Restart = "on-failure";
      RestartSec = "15s";
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  systemd.user.services.filen-webdav = {
    Unit = {
      Description = "Filen CLI Local WebDAV Server";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };

    Service = {
      Type = "simple";
      Environment = [
        "HOME=${homeDir}"
        "NODE_OPTIONS=--no-deprecation"
      ];
      ExecStart = "${pkgs.filen-cli}/bin/filen webdav --w-user ${webdavUser} --w-password ${webdavPass} --w-hostname ${webdavHost} --w-port ${webdavPort}";
      Restart = "on-failure";
      RestartSec = "10s";
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  systemd.user.services.filen-mount = {
    Unit = {
      Description = "Mount Filen WebDAV at ~/Filen";
      After = [ "filen-webdav.service" ];
      Requires = [ "filen-webdav.service" ];
    };

    Service = {
      Type = "simple";
      ExecStartPre = [
        "${pkgs.coreutils}/bin/mkdir -p ${mountPoint}"
        "${pkgs.coreutils}/bin/sleep 2"
      ];
      ExecStart = pkgs.writeShellScript "mount-filen" ''
        PASS_OBSCURED=$(${pkgs.rclone}/bin/rclone obscure "${webdavPass}")
        exec ${pkgs.rclone}/bin/rclone mount :webdav: "${mountPoint}" \
          --webdav-url="http://${webdavHost}:${webdavPort}" \
          --webdav-user="${webdavUser}" \
          --webdav-pass="$PASS_OBSCURED" \
          --vfs-cache-mode writes \
          --dir-cache-time 30s
      '';
      ExecStop = "${pkgs.fuse3}/bin/fusermount3 -u ${mountPoint}";
      Restart = "on-failure";
      RestartSec = "10s";
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  programs.fish.shellAbbrs = {
    fsync = "NODE_OPTIONS=--no-deprecation filen sync";
    flog = "journalctl --user -u filen-sync -u filen-webdav -u filen-mount -f";
  };
}
