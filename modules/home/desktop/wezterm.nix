# ░▒▓ WEZTERM ▓▒░ ──────────────────────────────────────────────
# scope    USER
# concern  terminal emulator (colours and font come from stylix)
# owns     programs.wezterm
# debug    wezterm show-keys --lua
# ──────────────────────────────────────────────────────────────

{ ... }:
{
  programs.wezterm = {
    enable = true;
    # Stylix automatically injects colors, font, and font_size via HM.
    # It also handles opacity via stylix.opacity.terminal if you set it globally.
    extraConfig = ''
      local config = wezterm.config_builder()

      -- Wayland & niri integration
      config.enable_wayland = true
      config.window_decorations = "NONE"        -- matches csd.preferred = "none"
      config.enable_tab_bar = false             -- let niri handle windows/tabs
      config.adjust_window_size_when_changing_font_size = false

      -- Padding (matches pad = "16x16 center")
      config.window_padding = {
        left = 16,
        right = 16,
        top = 16,
        bottom = 16,
      }

      -- Opacity (matches alpha = "0.68")
      config.window_background_opacity = 0.68

      -- Mouse (matches mouse.hide-when-typing = "yes")
      config.hide_mouse_cursor_when_typing = true

      -- Performance / Yazi (Kitty Graphics Protocol)
      config.enable_kitty_graphics = true

      return config
    '';
  };
}
