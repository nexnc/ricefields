# ░▒▓ FILEN ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  encrypted cloud sync, desktop client & FUSE mount
# owns     filen-desktop · filen-cli · rclone · fuse3 · filen-webdav · filen-mount
# debug    journalctl --user -u filen-webdav -u filen-mount -f
# ──────────────────────────────────────────────────────────────

{ config, pkgs, ... }:
let
  homeDir = config.home.homeDirectory;
  mountPoint = "${homeDir}/Filen";

  webdavHost = "127.0.0.1";
  webdavPort = "4000";
  webdavUser = "nexnc";
  webdavPass = "filen-local-webdav"; # move to agenix/sops EnvironmentFile if desired
  commonNodeEnv = [
    "HOME=${homeDir}"
    "NODE_OPTIONS=--no-deprecation"
  ];

  # Desktop AppImage wrapped to bypass nixpkgs Electron mismatch
  desktopVersion = "3.0.55";
  desktopSrc = pkgs.fetchurl {
    url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${desktopVersion}/Filen_linux_x86_64.AppImage";
    hash = "sha256-bX0ubnuLO8RgItqE09FraT6AjO56Mvc0pUaZhRx6vdc=";
  };

  filenDesktop = pkgs.appimageTools.wrapType2 {
    pname = "filen-desktop";
    version = desktopVersion;
    src = desktopSrc;

    extraInstallCommands = let
      appimageContents = pkgs.appimageTools.extract {
        pname = "filen-desktop";
        version = desktopVersion;
        src = desktopSrc;
      };
    in ''
      desktop=$(find ${appimageContents} -maxdepth 2 -name '*.desktop' | head -n1)
      if [ -n "$desktop" ]; then
        install -m 444 -D "$desktop" $out/share/applications/filen-desktop.desktop
        substituteInPlace $out/share/applications/filen-desktop.desktop \
          --replace-warn 'Exec=AppRun' 'Exec=filen-desktop'
      fi
      if [ -d ${appimageContents}/usr/share/icons ]; then
        cp -r ${appimageContents}/usr/share/icons $out/share/
      fi
    '';
  };
in
{
  home.packages = [
    filenDesktop
    pkgs.filen-cli
    pkgs.rclone
    pkgs.fuse3
  ];

  systemd.user.services.filen-webdav = {
    Unit = {
      Description = "Filen CLI Local WebDAV Server";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };

    Service = {
      Type = "simple";
      Environment = commonNodeEnv;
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
      Environment = [
        "HOME=${homeDir}"
        "PATH=/run/wrappers/bin:${config.home.profileDirectory}/bin:${pkgs.rclone}/bin:${pkgs.fuse3}/bin:/usr/bin:/bin"
      ];
      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${mountPoint}";
      ExecStart = pkgs.writeShellScript "mount-filen-webdav" ''
        set -euo pipefail
        for _ in $(seq 1 30); do
          if (exec 3<>/dev/tcp/${webdavHost}/${webdavPort}) 2>/dev/null; then
            exec 3>&- 3<&-
            break
          fi
          sleep 1
        done

        PASS_OBSCURED=$(${pkgs.rclone}/bin/rclone obscure "${webdavPass}")
        exec ${pkgs.rclone}/bin/rclone mount :webdav: "${mountPoint}" \
          --webdav-url="http://${webdavHost}:${webdavPort}" \
          --webdav-user="${webdavUser}" \
          --webdav-pass="$PASS_OBSCURED" \
          --vfs-cache-mode writes \
          --dir-cache-time 30s
      '';
      ExecStop = "-${pkgs.fuse3}/bin/fusermount3 -u ${mountPoint}";
      Restart = "on-failure";
      RestartSec = "10s";
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  programs.fish.shellAbbrs = {
    flog = "journalctl --user -u filen-webdav -u filen-mount -f";
  };
}
