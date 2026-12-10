# ░▒▓ VCS ▓▒░ ──────────────────────────────────────────────────
# scope    USER
# concern  version control; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./identity.nix
    ./git.nix
    ./jujutsu.nix
    ./lazygit.nix
    ./gitui.nix
  ];
}
