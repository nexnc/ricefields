# ░▒▓ STORAGE ▓▒░ ──────────────────────────────────────────────
# scope    HOST
# concern  extra drives that only raven has
# owns     fileSystems."/mnt/Data"
# debug    findmnt /mnt/Data · lsblk -f
# ──────────────────────────────────────────────────────────────

_: {
  fileSystems."/mnt/Data" = {
    device = "UUID=d60c75ae-fc6a-4491-b591-91397bd46aaf";
    fsType = "ext4";
    options = [ "nofail" ];
  };
}
