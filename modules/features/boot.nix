{
  flake.modules.nixos.boot = {
    boot.loader.limine = {
      enable = true;
      maxGenerations = 5;
    };
    boot.loader.efi.canTouchEfiVariables = true;
    boot.plymouth.enable = true;
  };
}
