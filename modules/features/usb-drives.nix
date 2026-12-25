{
  flake.modules.nixos.usb-drives = 
    { pkgs, ... }:
    {
      programs.udisks2.enable = true;

      environment.systemPackages = [
        pkgs.ventoy-full-qt
      ];
    };
}
