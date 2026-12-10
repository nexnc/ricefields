# ░▒▓ DEVSHELL ▓▒░ ─────────────────────────────────────────────
# scope    FLAKE
# concern  tooling for working on THIS repo (not your projects)
# owns     devShells.default · formatter
# debug    nix develop · direnv allow
# ──────────────────────────────────────────────────────────────

_: {
  perSystem =
    { pkgs, ... }:
    {
      formatter = pkgs.nixfmt;

      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          just
          nvd
          statix
          deadnix
          nixfmt
        ];
      };
    };
}
