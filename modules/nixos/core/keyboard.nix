# ░▒▓ KEYBOARD ▓▒░ ─────────────────────────────────────────────
# scope    SYSTEM
# concern  keymap for the console and the login greeter
# owns     services.xserver.xkb · console.keyMap
# debug    localectl status
# ──────────────────────────────────────────────────────────────

_: {
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  console.keyMap = "us";
}
