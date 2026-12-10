# ░▒▓ FOOT ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  terminal emulator (colours and font come from stylix)
# owns     programs.foot
# debug    foot --check-config
# ──────────────────────────────────────────────────────────────

_: {
  programs.foot = {
    enable = true;
    settings = {
      csd.preferred = "none";
      mouse.hide-when-typing = "yes";
    };
  };
}
