{ inputs, config, ... }:
let
  name = config.local.user;
  home = "/home/${name}";
in
{
  flake.modules.nixos.user = {
    imports = [
      inputs.hjem.nixosModules.default
      inputs.nix-secrets.nixosModules.default
    ];

    users.mutableUsers = false;
    users.users.${name} = {
      isNormalUser = true;
      uid = 1000;
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
      hashedPasswordFile = config.security.nix-secrets.secrets.${name}.path;
    };

    preservation.preserveAt."/persistent".users.${name}.directories = [
      {
        directory = ".ssh";
        mode = "0700";
      }
      "nixos-config"
      "Documents"
      "Downloads"
      "Pictures"
      "Projects"
      ".local/share/nix"
      ".local/state/nix"
    ];

    # parents of preserved dirs must belong to the user, not root
    systemd.tmpfiles.settings.preservation =
      let
        owned = {
          d = {
            user = name;
            group = "users";
            mode = "0755";
          };
        };
      in
      {
        "${home}/.local" = owned;
        "${home}/.local/share" = owned;
        "${home}/.local/state" = owned;
      };

    hjem.users.${name}.enable = true;
  };
}
