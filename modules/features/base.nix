{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      time.timeZone = "America/New_York";
      i18n.defaultLocale = "en_US.UTF-8";

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
      };

      environment.systemPackages = with pkgs; [
        git
      ];
    };
}
