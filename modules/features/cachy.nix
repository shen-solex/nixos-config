{ inputs, config, ... }:
let
  name = config.local.user;
  home = "/home/${name}";
in
{
  flake.modules.nixos.cachy = { config, pkgs, ... }: {
    imports = with inputs.chaotic.nixosModules; [
      nyx-cache
      nyx-overlay
      nyx-registry
    ];

    boot.kernelPackages = pkgs.linuxPackages_cachyos-lts;
  };
}
