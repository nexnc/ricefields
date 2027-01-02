# ░▒▓ NIRI-BINDS ▓▒░ ───────────────────────────────────────────
# scope    USER
# concern  every keybinding, grouped by purpose
# owns     programs.niri.settings.binds
# debug    niri validate · niri msg action <name>
# ──────────────────────────────────────────────────────────────

{ config, lib, ... }:
let
  shots = "${config.home.homeDirectory}/Pictures/Screenshots";

  # helpers
  spawn = cmd: { action.spawn = cmd; };
  dms = args: spawn ([ "dms" ] ++ args);
  ipc =
    args:
    dms (
      [
        "ipc"
        "call"
      ]
      ++ args
    );
  act = name: { action.${name} = { }; }; # action without arguments
  actWith = name: arg: { action.${name} = arg; }; # action with an argument

  launchers = {
    "Mod+Return" = spawn [ "foot" ];
    "Mod+R" = ipc [
      "spotlight"
      "toggle"
    ];
    "Mod+B" = spawn [ "librewolf" ];
    "Mod+E" = spawn [
      "foot"
      "-e"
      "yazi"
    ];
    "Mod+A" = spawn [
      "waydroid"
      "show-full-ui"
    ];
    "Mod+L" = ipc [
      "lock"
      "lock"
    ];
    "Mod+W" = ipc [
      "clipboard"
      "toggle"
    ];
    "Mod+M" = spawn [
      "foot"
      "-e"
      "rmpc"
    ];
    "Mod+Z" = spawn [
      "foot"
      "-e"
      "zellij"
      "attach"
      "-c"
      "main"
    ];
  };

  shell = {
    "Mod+N" = ipc [
      "notifications"
      "toggleDoNotDisturb"
    ];
    "Mod+Shift+W" = ipc [
      "wallpaper"
      "next"
    ];
    "Mod+Shift+T" = ipc [
      "theme"
      "toggle"
    ];
  };

  windows = {
    "Mod+Shift+Slash" = act "show-hotkey-overlay";
    "Mod+C" = act "close-window";
    "Mod+F" = act "maximize-column";
    "Mod+Shift+F" = act "fullscreen-window";
    "Mod+V" = act "toggle-window-floating";
    "Mod+Space" = act "switch-focus-between-floating-and-tiling";
    "Mod+Shift+R" = act "switch-preset-column-width";
    "Mod+Comma" = act "consume-window-into-column";
    "Mod+Period" = act "expel-window-from-column";
    "Mod+BracketLeft" = act "consume-or-expel-window-left";
    "Mod+BracketRight" = act "consume-or-expel-window-right";
  };

  focus = {
    "Mod+Left" = act "focus-column-left";
    "Mod+Right" = act "focus-column-right";
    "Mod+Up" = act "focus-window-up";
    "Mod+Down" = act "focus-window-down";
  };

  move = {
    "Mod+Shift+Left" = act "move-column-left";
    "Mod+Shift+Right" = act "move-column-right";
    "Mod+Shift+Up" = act "move-window-up";
    "Mod+Shift+Down" = act "move-window-down";
  };

  resize = {
    "Mod+Minus" = actWith "set-column-width" "-10%";
    "Mod+Equal" = actWith "set-column-width" "+10%";
    "Mod+Shift+Minus" = actWith "set-window-height" "-10%";
    "Mod+Shift+Equal" = actWith "set-window-height" "+10%";
  };

  workspaces =
    lib.mergeAttrsList (
      map (
        n:
        let
          s = toString n;
        in
        {
          "Mod+${s}" = actWith "focus-workspace" n;
          "Mod+Shift+${s}" = actWith "move-column-to-workspace" n;
        }
      ) (lib.range 1 9)
    )
    // {
      "Mod+Tab" = act "focus-workspace-previous";
      "Mod+Page_Up" = act "focus-workspace-up";
      "Mod+Page_Down" = act "focus-workspace-down";
      "Mod+Shift+Page_Up" = act "move-column-to-workspace-up";
      "Mod+Shift+Page_Down" = act "move-column-to-workspace-down";
    };

  screenshots = {
    "Print" = dms [
      "screenshot"
      "-d"
      shots
    ];
    "Mod+Shift+Print" = dms [
      "screenshot"
      "full"
      "-d"
      shots
    ];
    "Mod+Print" = dms [
      "screenshot"
      "window"
      "-d"
      shots
    ];
  };

  media = {
    "XF86AudioRaiseVolume" = spawn [
      "wpctl"
      "set-volume"
      "@DEFAULT_AUDIO_SINK@"
      "5%+"
    ];
    "XF86AudioLowerVolume" = spawn [
      "wpctl"
      "set-volume"
      "@DEFAULT_AUDIO_SINK@"
      "5%-"
    ];
    "XF86AudioMute" = spawn [
      "wpctl"
      "set-mute"
      "@DEFAULT_AUDIO_SINK@"
      "toggle"
    ];
    "XF86AudioPlay" = spawn [
      "playerctl"
      "play-pause"
    ];
    "XF86AudioNext" = spawn [
      "playerctl"
      "next"
    ];
    "XF86AudioPrev" = spawn [
      "playerctl"
      "previous"
    ];
  };

  session = {
    "Mod+Shift+E" = ipc [
      "powermenu"
      "toggle"
    ];
    "Mod+Shift+Q" = act "quit";
  };
in
{
  programs.niri.settings.binds = lib.mergeAttrsList [
    launchers
    shell
    windows
    focus
    move
    resize
    workspaces
    screenshots
    media
    session
  ];
}
