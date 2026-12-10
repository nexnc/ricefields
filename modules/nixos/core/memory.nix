# ░▒▓ MEMORY ▓▒░ ───────────────────────────────────────────────
# scope    SYSTEM
# concern  swap and memory pressure behaviour
# owns     zramSwap · vm.swappiness
# debug    zramctl · swapon --show · sysctl vm.swappiness
# ──────────────────────────────────────────────────────────────

_: {
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  boot.kernel.sysctl."vm.swappiness" = 10;
}
