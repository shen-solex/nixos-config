{ self, inputs, ... }: {
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      disabledModules = [ "programs/tack.nix" ];
      imports = [ inputs.tack.nixosModules.default ];

      time.timeZone = "America/New_York";
      i18n.defaultLocale = "en_US.UTF-8";

      programs.tack.enable = true;

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      nix.settings = {
        extra-substituters = [ "https://cache.manic.systems" ];
        extra-trusted-public-keys = [ "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s" ];
      };

      programs.nh = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.nh-wrapped;
        clean = {
          enable = true;
          extraArgs = "--keep 5 --keep-since 3d";
        };
      };

      environment.systemPackages = with pkgs; [
        git
      ];
    };

  perSystem = { pkgs, lib, ... }: {
    packages.nh-wrapped = inputs.wrappers.wrappers.nh.wrap {
      inherit pkgs;
      rom = true;
      searchChannel = "nixpkgs-26.11";
      flake = "/home/lhu/nixos-config";
    };
  };
}
