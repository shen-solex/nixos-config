{ config, pkgs, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.git = {
    hjem.users.${name}.packages = [
      pkgs.gh
    ];
  };
}
