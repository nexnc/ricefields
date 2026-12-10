# ░▒▓ CLI-TOOLS ▓▒░ ────────────────────────────────────────────
# scope    USER
# concern  modern replacements for coreutils, plus the abbreviations that swap them in
# owns     eza · ripgrep · fd · bat · dust · duf · procs · btop · ...
# debug    abbr --show | rg -w 'ls|grep|cat'
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    eza
    ripgrep
    fd
    bat
    dust
    duf
    procs
    btop
    tldr
    tokei
    just
    hyperfine
    fastfetch
    glow
    figlet
    lolcat
  ];

  programs.fish.shellAbbrs = {
    ff = "fastfetch";

    ls = "eza --icons";
    ll = "eza -l --icons --git";
    la = "eza -la --icons --git";
    tree = "eza --tree --icons";

    grep = "rg";
    find = "fd";
    cat = "bat";

    ps = "procs";
    du = "dust";
    df = "duf";
    top = "btop";
  };
}
