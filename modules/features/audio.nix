{ config, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.audio = {
    services.pipewire = {
      enable = true;
      pulse.enable = true;
    };

    preservation.preserveAt."/persistent".users.${name}.directories = [ ".local/state/wireplumber" ];
  };
}
