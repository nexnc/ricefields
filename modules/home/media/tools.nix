# ░▒▓ MEDIA-TOOLS ▓▒░ ──────────────────────────────────────────
# scope    USER
# concern  command-line media utilities and helpers other configs call
# owns     ffmpeg · yt-dlp · ytfzf · playerctl · nsxiv
# debug    which playerctl nsxiv  (niri binds and yazi call these)
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ffmpeg
    yt-dlp
    ytfzf
    playerctl # niri media keys
    nsxiv # yazi image opener
  ];
}
