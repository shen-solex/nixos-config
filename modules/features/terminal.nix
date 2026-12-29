{ self, config, inputs, ... }:
let
  name = config.local.user;
  home = "/home/${name}";
in
{
  flake.modules.nixos.terminal = { pkgs, ... }:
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
          serviceConfig = {
            ExecStart = "${foot}/bin/foot --server";
            Restart = "on-failure";
          };
          path = [
            "/run/wrappers"
            "${home}/.nix-profile"
            "/nix/profile"
            "${home}/.local/state/nix/profile"
            "/etc/profiles/per-user/${name}"
            "/nix/var/nix/profiles/default"
            "/run/current-system/sw"
          ];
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
