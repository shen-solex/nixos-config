{ inputs, config, ... }:
let
  features = config.flake.modules.nixos;
in
{
  flake.nixosConfigurations.cookie = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.nixos-hardware.nixosModules.dell-xps-13-9360
      features.base
      features.boot
      features.disk
      features.ephemeral
      features.networking
      features.user
      features.laptop
      features.xps9360
    ];
  };

  # Everything specific to this one machine
  flake.modules.nixos.xps9360 =
    { lib, ... }:
    {
      nixpkgs.hostPlatform = "x86_64-linux";
      networking.hostName = "cookie";
      system.stateVersion = "26.11"; # set once at install, then leave it

      local.disk = "/dev/disk/by-id/nvme-PM961_NVMe_SAMSUNG_256GB__S364NX0J727863";

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "nvme"
        "usb_storage"
        "sd_mod"
        "rtsx_pci_sdmmc"
        "tpm_tis"
        "tpm_crb"
      ];
      boot.kernelModules = [ "kvm-intel" "tpm_tis" "tpm_crb" ];
      hardware.enableRedistributableFirmware = true; # Wi-Fi and GPU blobs
      hardware.cpu.intel.updateMicrocode = lib.mkDefault true;
    };
}
