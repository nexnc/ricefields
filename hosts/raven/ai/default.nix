# ░▒▓ AI ▓▒░ ───────────────────────────────────────────────────
# scope    HOST
# concern  local LLM stack; aggregator only
# owns     imports
# ──────────────────────────────────────────────────────────────

{
  imports = [
    ./ollama.nix
    ./open-webui.nix
  ];
}
