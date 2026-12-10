# ░▒▓ BASE ▓▒░ ─────────────────────────────────────────────────
# scope    USER
# concern  who this home belongs to and its state version
# owns     home.username · home.homeDirectory · home.stateVersion
# debug    echo $HOME · just where home-manager.users.nexnc.home.stateVersion
# ──────────────────────────────────────────────────────────────

{ osConfig, ... }:
let
  username = osConfig.user.name;
in
{
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.05";
  };
}
