# ░▒▓ NIRI-STARTUP ▓▒░ ─────────────────────────────────────────
# scope    USER
# concern  programs launched when the session starts
# owns     programs.niri.settings.spawn-at-startup
# debug    journalctl --user -b | rg filen
# ──────────────────────────────────────────────────────────────

_: {
  programs.niri.settings.spawn-at-startup = [
    # wait for the shell (dms) so the tray exists, then start Filen
    { command = [ "sh" "-c" "systemctl --user is-active --quiet dms.service || sleep 3; exec filen-desktop" ]; }
  ];
}
