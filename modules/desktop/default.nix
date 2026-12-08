{ config, lib, ... }:

{
  imports = [
    ./greeter.nix
    ./desktop.nix
    ./services.nix
    ./fonts.nix
    ./security.nix
    ./packages.nix
    ./steam.nix
    ./stylix.nix
    ./dux-shell.nix
  ];
}
