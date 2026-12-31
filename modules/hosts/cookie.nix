{ inputs, config, ... }:
let
  features = config.flake.modules.nixos;
in
{
  flake.nixosConfigurations.cookie = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      "${inputs.nixos-hardware}/common/cpu/intel/kaby-lake"
      inputs.nixos-hardware.nixosModules.common-pc-laptop
      inputs.nixos-hardware.nixosModules.common-pc-laptop-ssd
      features.base
      features.boot
      features.disk
      features.ephemeral
      features.networking
      features.user
      features.secrets
      features.laptop
      features.xps9365
      features.ssh
      features.git
      features.cachy
      features.graphical
      features.audio
      features.terminal
      features.browser
    ];
  };

  # Everything specific to this one machine
  flake.modules.nixos.xps9365 =
    { lib, ... }:
    {
      nixpkgs.hostPlatform = "x86_64-linux";
      networking.hostName = "cookie";
      system.stateVersion = "26.11"; # set once at install, then leave it

      local.disk = "/dev/disk/by-id/nvme-PM961_NVMe_SAMSUNG_256GB__S364NX0J727863";
      local.keyboard = "/dev/input/by-path/platform-i8042-serio-0-event-kbd";

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "nvme"
        "usb_storage"
        "sd_mod"
        "rtsx_pci_sdmmc"
      ];
      boot.kernelModules = [ "kvm-intel" ];
      hardware.enableRedistributableFirmware = true; # Wi-Fi and GPU blobs
      hardware.cpu.intel.updateMicrocode = lib.mkDefault true;
      services.thermald.enable = true;
      systemd.tpm2.enable = false;
      boot.initrd.systemd.tpm2.enable = false;
    };
}
