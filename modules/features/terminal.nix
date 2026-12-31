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
    { pkgs, utils, config, lib, ... }:
    let
      foot = self.packages.${pkgs.stdenv.hostPlatform.system}.foot-wrapped;
      kitty = self.packages.${pkgs.stdenv.hostPlatform.system}.kitty-wrapped;
      shell = utils.toShellPath config.users.users.${name}.shell;
    in
    {
      fonts.packages = [
        pkgs.nerd-fonts.blex-mono
        pkgs.nerd-fonts.jetbrains-mono
      ];

      hjem.users.${name} = {
        enable = true;
        packages = [ foot kitty ];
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
          services.kitty = {
            description = "Fast, feature-rich, GPU based terminal emulator";
            wantedBy = [ "graphical-session.target" ];
            partOf = [ "graphical-session.target" ];
            after = [ "graphical-session.target" ];
            enableDefaultPath = false;
            serviceConfig = {
              UnsetEnvironment = "__NIXOS_SET_ENVIRONMENT_DONE __ETC_PROFILE_DONE";
              ExecStart = "${shell} -l -c 'exec ${lib.getExe kitty} --single-instance --start-as-hidden'";
              Restart = "always";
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
    packages.kitty-wrapped = inputs.wrappers.wrappers.kitty.wrap {
      inherit pkgs;
      font.name = "JetBrainsMono Nerd Font";
      font.size = 12;
      settings.cursor_shape = "beam";
      settings.cursor_shape_unfocused = "unchanged";
      settings.include = "~/.config/kitty/themes/noctalia.conf";
    };
  };
}
