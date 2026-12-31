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
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      kitty = self.packages.${pkgs.stdenv.hostPlatform.system}.kitty-wrapped;
    in
    {
      fonts.packages = [
        pkgs.nerd-fonts.jetbrains-mono
      ];

      hjem.users.${name} = {
        enable = true;
        packages = [ kitty ];
        systemd.services.kitty = {
          description = "Fast, feature-rich, GPU based terminal emulator";
          wantedBy = [ "graphical-session.target" ];
          partOf = [ "graphical-session.target" ];
          after = [ "graphical-session.target" ];
          enableDefaultPath = false;
          serviceConfig = {
            ExecStart = "${lib.getExe kitty} --single-instance --start-as=hidden";
            Restart = "always";
          };
        };
      };
    };

  perSystem = { pkgs, lib, ... }: {
    packages.kitty-wrapped = inputs.wrappers.wrappers.kitty.wrap {
      inherit pkgs;
      font.name = "JetBrainsMono Nerd Font";
      font.size = 12;
      settings = {
        cursor_shape = "beam";
        cusor_shape_unfocused = "unchanged";
        include = "~/.config/kitty/themes/noctalia.conf";
      };
    };
  };
}
