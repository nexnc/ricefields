# ░▒▓ NIRI-STARTUP ▓▒░ ─────────────────────────────────────────
# scope    USER
# concern  programs launched when the session starts
# owns     programs.niri.settings.spawn-at-startup
# debug    journalctl --user -b
# ──────────────────────────────────────────────────────────────

_: {
  programs.niri.settings.spawn-at-startup = [
    { command = [ "filen-desktop" ]; }
    {
      command = [
        "waydroid"
        "session"
        "start"
      ];
    }
  ];
}
