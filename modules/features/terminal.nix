{
  self,
  config,
  inputs,
  utils,
  ...
}:
let
  name = config.local.user;
  home = "/home/${name}";
  shell = utils.toShellPath config.users.users.${user}.shell;
in
{
  flake.modules.nixos.terminal =
    { pkgs, ... }:
    let
      foot = self.packages.${pkgs.stdenv.hostPlatform.system}.foot-wrapped;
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
          font = "BlexMono Nerd Font Mono:size=12";
        };
        cursor = {
          style = "beam";
          unfocused-style = "none";
        };
      };
    };
  };
}
