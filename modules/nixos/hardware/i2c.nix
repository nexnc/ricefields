# ░▒▓ I2C ▓▒░ ──────────────────────────────────────────────────
# scope    SYSTEM
# concern  i2c bus access (monitor DDC/CI, sensors)
# owns     hardware.i2c · the user's i2c group
# debug    ls -l /dev/i2c-* · ddcutil detect
# ──────────────────────────────────────────────────────────────

{ config, ... }:
{
  hardware.i2c.enable = true;
  users.users.${config.user.name}.extraGroups = [ "i2c" ];
}
