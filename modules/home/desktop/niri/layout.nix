# ░▒▓ NIRI-LAYOUT ▓▒░ ──────────────────────────────────────────
# scope    USER
# concern  how windows are arranged and drawn
# owns     programs.niri.settings.layout · window-rules · blur · config.kdl
# debug    niri msg windows · niri validate
# ──────────────────────────────────────────────────────────────

{ config, lib, pkgs, ... }:
{
  programs.niri.settings = {
    layout = {
      gaps = 12;
      struts = {
        left = 0;
        right = 0;
        top = 0;
        bottom = 0;
      };
      background-color = "#000000";
      center-focused-column = "always";
      preset-column-widths = [
        { proportion = 0.33333; }
        { proportion = 0.5; }
        { proportion = 0.66667; }
      ];

      focus-ring.enable = lib.mkForce false;
      border = {
        enable = lib.mkForce true;
        width = lib.mkForce 1;
        active.color = lib.mkForce "#ffffff26";
        inactive.color = lib.mkForce "#ffffff0d";
      };

      shadow = {
        enable = true;
        softness = 24;
        spread = 4;
        offset = {
          x = 0;
          y = 6;
        };
        color = lib.mkForce "#00000066";
      };
    };

    window-rules = [
      {
        geometry-corner-radius = {
          top-left = 12.0;
          top-right = 12.0;
          bottom-left = 12.0;
          bottom-right = 12.0;
        };
        clip-to-geometry = true;
        open-maximized = true;
        draw-border-with-background = false;
      }
    ];
  };

  home.file."${config.home.homeDirectory}/.config/niri-config".source = lib.mkForce (
    pkgs.writeText "config.kdl" ''
      ${config.programs.niri.finalConfig}

      blur {
          passes 3
          offset 3.0
          noise 0.015
          saturation 1.0
      }

      window-rule {
          match app-id="^foot$"
          match app-id="^footclient$"
          match app-id=r#"^(foot|org\.wezfurlong\.wezterm)$"#
          background-effect {
              blur true
          }
      }

      window-rule {
          match is-floating=true
          background-effect {
              xray false
          }
      }
    ''
  );
}
