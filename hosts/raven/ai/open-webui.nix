# ░▒▓ OPEN-WEBUI ▓▒░ ───────────────────────────────────────────
# scope    HOST
# concern  browser front-end for Ollama
# owns     services.open-webui · its firewall port
# debug    journalctl -u open-webui · ss -tlnp | grep 8080
# ──────────────────────────────────────────────────────────────

_: {
  services.open-webui = {
    enable = true;
    port = 8080;
    environment.OLLAMA_BASE_URL = "http://127.0.0.1:11434";
  };

  # NOTE: open-webui binds 127.0.0.1 unless `host` is overridden, so this rule
  # only matters if you set services.open-webui.host = "0.0.0.0".
  networking.firewall.allowedTCPPorts = [ 8080 ];
}
