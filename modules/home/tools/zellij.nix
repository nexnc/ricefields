# ░▒▓ ZELLIJ ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  terminal multiplexer (colours come from stylix)
# owns     programs.zellij
# debug    zellij setup --check
# ──────────────────────────────────────────────────────────────

_: {
  programs.zellij = {
    enable = true;
    enableFishIntegration = false;

    settings = {
      show_startup_tips = false;
      mouse_mode = true;
      pane_frames = false;
      default_layout = "compact";
      simplified_ui = true;
      default_mode = "normal";
      on_force_close = "detach";
    };
  };
}
