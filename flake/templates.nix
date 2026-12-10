# ░▒▓ TEMPLATES ▓▒░ ────────────────────────────────────────────
# scope    FLAKE
# concern  registers the per-project dev-shell templates
# owns     flake.templates
# debug    nix flake init -t .#rust   (in an empty dir)
# ──────────────────────────────────────────────────────────────

_: {
  flake.templates = {
    rust = {
      path = ../templates/rust;
      description = "Rust dev shell (rustc, cargo, clippy, rust-analyzer)";
    };
    cpp = {
      path = ../templates/cpp;
      description = "C++ dev shell (gcc, clang, cmake, gdb, pixi)";
    };
    python = {
      path = ../templates/python;
      description = "Python dev shell (python3, uv)";
    };
  };
}
