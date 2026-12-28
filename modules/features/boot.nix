{ inputs, ... }:
{
  flake.modules.nixos.boot = { lib, ... }: {
    imports = [
      inputs.lanzaboote.nixosModules.lanzaboote
    ];
    boot.loader.systemd-boot.enable = lib.mkForce false;

    boot.lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      autoGenerateKeys.enable = true;
      autoEnrollKeys.enable = true;
      autoEnrollKeys.autoReboot = true;
    };

    boot.loader.efi.canTouchEfiVariables = true;
    boot.plymouth.enable = true;
  };
}
