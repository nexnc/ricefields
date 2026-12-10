#!/usr/bin/env bash
# Carry over the files that must NOT be regenerated: secrets, sops rules,
# license, and your starship prompt (it holds private-use glyphs).
# usage: tools/migrate.sh /path/to/old/nixos-config
set -euo pipefail
OLD="${1:?usage: migrate.sh /path/to/old/repo}"
NEW="$(cd "$(dirname "$0")/.." && pwd)"

cp -r  "$OLD/secrets"          "$NEW/"
cp -f  "$OLD/.sops.yaml"       "$NEW/" 2>/dev/null || echo "note: no .sops.yaml found"
cp -f  "$OLD/LICENSE"          "$NEW/" 2>/dev/null || true
cp -f  "$OLD/flake.lock"       "$NEW/" 2>/dev/null || true
cp -f  "$OLD/hosts/raven/hardware-configuration.nix" "$NEW/hosts/raven/"

{
cat <<'HDR'
# ░▒▓ STARSHIP ▓▒░ ─────────────────────────────────────────────
# scope    USER
# concern  prompt (kept verbatim from the previous config)
# owns     programs.starship
# debug    starship explain · starship config
# ──────────────────────────────────────────────────────────────

HDR
cat "$OLD/modules/home/programs/starship.nix"
} > "$NEW/modules/home/shell/starship.nix"

echo "done. next: cd $NEW && git add -A && nix flake lock && just check && just diff"
