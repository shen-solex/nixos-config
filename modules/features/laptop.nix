{
  flake.modules.nixos.laptop = {
    services.fwupd.enable = true; # Dell ships BIOS updates through LVFS
    services.power-profiles-daemon.enable = true;
    services.fstrim.enable = true;
    zramSwap.enable = true;

    preservation.preserveAt."/persistent".directories = [
      "/var/lib/fwupd"
      "/var/lib/power-profiles-daemon"
    ];
  };
}
