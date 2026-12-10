# ░▒▓ MPV ▓▒░ ──────────────────────────────────────────────────
# scope    USER
# concern  video player, uosc UI, scripts
# owns     programs.mpv
# debug    mpv --msg-level=all=debug <file>
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  programs.mpv = {
    enable = true;
    scripts = with pkgs.mpvScripts; [
      uosc
      thumbfast
      sponsorblock
      mpris
    ];

    config = {
      osc = "no";
      osd-bar = "no";
      border = "no";
      hwdec = "auto-safe";
      ytdl-format = "bestvideo[height<=?1080]+bestaudio/best";
    };

    bindings = {
      "m" = "script-binding uosc/menu";
      # NOTE: this replaces mpv's default "q" (quit). Use Q or Ctrl+q to quit.
      "q" = "script-binding uosc/stream-quality";
    };
  };
}
