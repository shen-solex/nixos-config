{
  self,
  config,
  inputs,
  ...
}:
let
  name = config.local.user;
in
{
  flake.modules.nixos.git = { pkgs, ... }: {
    hjem.users.${name} = {
      packages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.git-wrapped ];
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

  perSystem = { pkgs, lib, ... }: {
    packages.git-wrapped = inputs.wrappers.wrappers.git.wrap {
      inherit pkgs;
      configFile.content = ''
        [user]
        	name = Larry Hu
        	email = 199412713+shen-solex@users.noreply.github.com
      '';
    };
  };
}
