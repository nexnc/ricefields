# ░▒▓ KEYRING-CLIENT ▓▒░ ───────────────────────────────────────
# scope    USER
# concern  tells user programs to use the system's secret service
# owns     PYTHON_KEYRING_BACKEND
# debug    python -c 'import keyring; print(keyring.get_keyring())'
# NOTE     the daemon itself is SYSTEM scope: modules/nixos/security/keyring.nix
# ──────────────────────────────────────────────────────────────

_: {
  home.sessionVariables.PYTHON_KEYRING_BACKEND = "keyring.backends.libsecret.Keyring";
}
