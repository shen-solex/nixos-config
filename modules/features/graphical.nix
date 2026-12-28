{ inputs, config, ... }:
let
  name = config.local.user;
  home = "/home/${name}";
in
{
  flake.modules.nixos.graphical = { config, pkgs, ... }: {
    imports = [
      inputs.noctalia-greeter.nixosModules.default
      
    ];

    disabledModules = [
      "services/displayManager/noctalia-greeter"
    ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
          path = pkgs.bibata-cursors;
        };
      };
    };
  };
}
