{ inputs, ... }:
{
  flake.modules.nixos.boot = {
    imports = [
      inputs.lanzaboote.nixosModules.lanzaboote
    ];
    boot.loader.systemd-boot.enable = lib.mkForce = false;

    boot.lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };

    boot.loader.efi.canTouchEfiVariables = true;
    boot.plymouth.enable = true;
  };
}
