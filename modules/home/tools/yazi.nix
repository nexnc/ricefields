# ░▒▓ YAZI ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  terminal file manager; images open in nsxiv
# owns     programs.yazi
# debug    yazi --debug
# ──────────────────────────────────────────────────────────────

_: {
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      opener.image = [
        {
          run = ''nsxiv "$@"'';
          block = false;
          orphan = true;
        }
      ];
      open.prepend_rules = [
        {
          mime = "image/*";
          use = "image";
        }
      ];
    };
  };
}
