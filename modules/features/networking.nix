{
  flake.modules.nixos.networking = {
    networking.networkmanager.enable = true;
    hardware.bluetooth.enable = true;

    preservation.preserveAt."/persistent".directories = [
      "/etc/NetworkManager/system-connections"
      "/var/lib/NetworkManager"
      "/var/lib/bluetooth"
    ];
  };
}
