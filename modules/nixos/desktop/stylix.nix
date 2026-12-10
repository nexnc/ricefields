# ░▒▓ STYLIX ▓▒░ ───────────────────────────────────────────────
# scope    SYSTEM (themes the USER scope too)
# concern  one colour scheme + fonts + cursor + icons for everything
# owns     options.profile.theme · stylix
# debug    just value stylix.base16Scheme · just where profile.theme
# ──────────────────────────────────────────────────────────────

{ config, lib, pkgs, ... }:
let
  schemes = "${pkgs.base16-schemes}/share/themes";
  themes = {
    rose-pine = "${schemes}/rose-pine.yaml";
    eldritch = "${schemes}/eldritch.yaml";
    mellow-purple = "${schemes}/mellow-purple.yaml";
    catppuccin-mocha = "${schemes}/catppuccin-mocha.yaml";
  };
in
{
  options.profile.theme = lib.mkOption {
    type = lib.types.str;
    default = "eldritch";
    description = "Colour theme name; one of the keys in `themes` above.";
  };

  config.stylix = {
    enable = true;
    base16Scheme = themes.${config.profile.theme} or themes.catppuccin-mocha;
    polarity = "dark";
    opacity.terminal = 0.80;

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      dark = "Papirus-Dark";
      light = "Papirus";
    };

    fonts = {
      monospace = { package = pkgs.nerd-fonts.jetbrains-mono; name = "JetBrainsMono Nerd Font"; };
      sansSerif = { package = pkgs.dejavu_fonts; name = "DejaVu Sans"; };
      serif = { package = pkgs.dejavu_fonts; name = "DejaVu Serif"; };
      emoji = { package = pkgs.noto-fonts-color-emoji; name = "Noto Color Emoji"; };
      sizes = { applications = 11; terminal = 14; desktop = 11; popups = 11; };
    };
  };
}
