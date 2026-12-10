# ░▒▓ HOME ▓▒░ ─────────────────────────────────────────────────
# scope    HOST (selects USER-scope modules)
# concern  which home-manager modules raven's user gets
# owns     home-manager.users.<name>.imports
# debug    just where home-manager.users.nexnc.programs.fish.enable
# ──────────────────────────────────────────────────────────────

{ config, ... }:
{
  home-manager.users.${config.user.name}.imports = [
    ../../modules/home/core
    ../../modules/home/dev
    ../../modules/home/shell
    ../../modules/home/editor
    ../../modules/home/vcs
    ../../modules/home/media
    ../../modules/home/desktop
    ../../modules/home/security
    ../../modules/home/apps
    ../../modules/home/tools
  ];
}
