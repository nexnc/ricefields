# ░▒▓ NIRI-LAYOUT ▓▒░ ──────────────────────────────────────────
# scope    USER
# concern  how windows are arranged and drawn
# owns     programs.niri.settings.layout · window-rules
# debug    niri msg windows
# ──────────────────────────────────────────────────────────────

_: {
  programs.niri.settings = {
    layout = {
      gaps = 5;
      background-color = "#000000";
      center-focused-column = "always";
      preset-column-widths = [
        { proportion = 0.33333; }
        { proportion = 0.5; }
        { proportion = 0.66667; }
      ];
    };

    # One global rule: rounded corners, new windows open maximized.
    window-rules = [
      {
        geometry-corner-radius = {
          top-left = 8.0;
          top-right = 8.0;
          bottom-left = 8.0;
          bottom-right = 8.0;
        };
        clip-to-geometry = true;
        open-maximized = true;
      }
    ];
  };
}
