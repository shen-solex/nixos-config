{ config, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.git = { pkgs, ... }: {
    hjem.users.${name} = {
      files.".ssh/config".text = ''
        Host github.com
          HostName github.com
          User git
          AddKeysToAgent yes
          IdentityFile ~/.ssh/id_ed25519_git
          IdentitiesOnly yes
      '';
    };
  };
}
