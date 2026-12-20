# ░▒▓ FILEN ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  encrypted cloud sync, desktop client & FUSE mount
# owns     filen-desktop · filen-cli · rclone · fuse3 · filen-mount
# debug    journalctl --user -u filen-mount -f
# ──────────────────────────────────────────────────────────────

{ config, pkgs, ... }:
let
  homeDir = config.home.homeDirectory;
  mountPoint = "${homeDir}/Filen";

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

  systemd.user.services.filen-mount = {
    Unit = {
      Description = "Mount Filen CLI";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };

    Service = {
      Type = "simple";
      Environment = [
        "HOME=${homeDir}"
        "PATH=${pkgs.fuse3}/bin:${pkgs.rclone}/bin:/run/wrappers/bin:${config.home.profileDirectory}/bin:/usr/bin:/bin"
      ];
      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${mountPoint}";
      ExecStart = "${pkgs.filen-cli}/bin/filen mount";
      ExecStop = "-${pkgs.fuse3}/bin/fusermount3 -u ${mountPoint}";
      Restart = "on-failure";
      RestartSec = "10s";
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  programs.fish.shellAbbrs = {
    flog = "journalctl --user -u filen-mount -f";
  };
}
