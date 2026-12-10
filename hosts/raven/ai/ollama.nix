# ░▒▓ OLLAMA ▓▒░ ───────────────────────────────────────────────
# scope    HOST
# concern  Ollama inference server on the Vega 8 iGPU via Vulkan
# owns     services.ollama · GPU device access for its unit
# debug    journalctl -u ollama · curl 127.0.0.1:11434
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-vulkan;
    environmentVariables = {
      GGML_VK_VISIBLE_DEVICES = "0";
      OLLAMA_IGPU_ENABLE = "1";
      # NOTE: "*" lets any web origin call the API; fine on localhost only.
      OLLAMA_ORIGINS = "*";
    };
    loadModels = [ ];
  };

  # The service runs under a dynamic user; give the unit (not a fake login
  # user) access to the GPU device nodes.
  systemd.services.ollama.serviceConfig.SupplementaryGroups = [
    "render"
    "video"
  ];
}
