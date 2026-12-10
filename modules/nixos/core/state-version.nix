# ░▒▓ STATE-VERSION ▓▒░ ────────────────────────────────────────
# scope    SYSTEM
# concern  the release this machine was FIRST installed with
# owns     system.stateVersion
# debug    NEVER bump this to "upgrade"; it is not the channel
# ──────────────────────────────────────────────────────────────

_: {
  system.stateVersion = "26.05";
}
