# ░▒▓ TOOLCHAINS ▓▒░ ───────────────────────────────────────────
# scope    USER
# concern  global language toolchains (per-project ones: `nix-init`)
# owns     python · uv · rustup · gcc · pixi · ~/.cargo/bin on PATH
# debug    which -a python3 cargo
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    python3
    uv
    rustup
    gcc
    pixi
  ];

  home.sessionPath = [ "$HOME/.cargo/bin" ];
}
