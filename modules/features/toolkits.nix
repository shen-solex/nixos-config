{ config, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.audio = { pkgs, ... }: {
    hjem.users.${name}.packages = with pkgs; [
      adw-gtk3
      nwg-look
    ];
  };
}
