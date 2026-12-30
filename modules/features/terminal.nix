{
  self,
  config,
  inputs,
  ...
}:
let
  name = config.local.user;
  home = "/home/${name}";
in
{
  flake.modules.nixos.terminal =
    { pkgs, utils, config, ... }:
    let
      foot = self.packages.${pkgs.stdenv.hostPlatform.system}.foot-wrapped;
      shell = utils.toShellPath config.users.users.${name}.shell;
    in
    {
      fonts.packages = [
        pkgs.nerd-fonts.blex-mono
      ];

      hjem.users.${name} = {
        enable = true;
        packages = [ foot ];
        systemd = {
          enable = true;
          services.foot = {
            description = "Fast, lightweight and minimalistic Wayland terminal emulator.";
            wantedBy = [ "graphical-session.target" ];
            partOf = [ "graphical-session.target" ];
            after = [ "graphical-session.target" ];
            enableDefaultPath = false;
            serviceConfig = {
              UnsetEnvironment = "__NIXOS_SET_ENVIRONMENT_DONE __ETC_PROFILE_DONE";
              ExecStart = "${shell} -l -c 'exec ${foot}/bin/foot --server'";
              Restart = "on-failure";
            };
          };
        };
      };
    };

  perSystem = { pkgs, lib, ... }: {
    packages.foot-wrapped = inputs.wrappers.wrappers.foot.wrap {
      inherit pkgs;
      settings = {
        main = {
          font = "BlexMono Nerd Font:size=12";
        };
        colors-dark = {
          alpha = 1.0;
          blur = "yes";
        };
        colors-light = {
          alpha = 1.0;
          blur = "yes";
        };
        cursor = {
          style = "beam";
          unfocused-style = "none";
        };
      };
    };
  };
}
