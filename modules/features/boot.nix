{
  flake.modules.nixos.boot = {
    boot.loader.limine = {
      enable = true;
      maxGenerations = 5;
      secureBoot = {
        enable = true;
        autoGenerateKeys = true;
        autoEnrollKeys.enable = true;
      };
    };
    boot.loader.efi.canTouchEfiVariables = true;
    boot.plymouth.enable = true;
  };
}
