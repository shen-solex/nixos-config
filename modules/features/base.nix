{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      time.timeZone = "America/New_York";
      i18n.defaultLocale = "en_US.UTF-8";

      programs.tack.enable = true;

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      programs.nh = {
        enable = true;
        flake = "/home/lhu/nixos-config";
        clean = {
          enable = true;
          extraArgs = "--keep 5 --keep-since 3d";
        };
      };

      environment.systemPackages = with pkgs; [
        git
      ];
    };
}
