# ░▒▓ SHELL ▓▒░ ────────────────────────────────────────────────
# scope    USER
# concern  interactive shell experience; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./fish.nix
    ./nixos.nix
    ./cli-tools.nix
    ./starship.nix
    ./zoxide.nix
    ./fzf.nix
    ./direnv.nix
  ];
}
