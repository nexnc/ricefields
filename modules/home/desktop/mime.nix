# ░▒▓ MIME ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  which app opens which file type (apps are installed in apps/)
# owns     xdg.mimeApps
# debug    xdg-mime query default text/html · cat ~/.config/mimeapps.list
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
let
  fileManager = "dfiles.desktop";
  browser = "librewolf.desktop";
  pdfViewer = "org.kde.okular.desktop";
in
{
  xdg.enable = true;
  xdg.configFile."mimeapps.list".force = true;
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "inode/directory" = fileManager;
      "text/html" = browser;
      "x-scheme-handler/http" = browser;
      "x-scheme-handler/https" = browser;
      "x-scheme-handler/about" = browser;
      "x-scheme-handler/unknown" = browser;
      "application/pdf" = pdfViewer;
    };

    defaultApplicationPackages = with pkgs; [
      mpv
      loupe
      kdePackages.kate
      kdePackages.okular
    ];
  };
}
