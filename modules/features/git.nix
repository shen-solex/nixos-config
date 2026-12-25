{ config, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.git = { pkgs, ... }: {
    hjem.users.${name}.packages = [
      pkgs.gh
    ];
  };
}
