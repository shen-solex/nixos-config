{ inputs, ... }:
{
  flake.modules.nixos.disk =
    { config, lib, ... }:
    {
      imports = [ inputs.disko.nixosModules.disko ];

      options.local.disk = lib.mkOption {
        type = lib.types.str;
        description = "Disk that disko will ERASE and partition";
      };

      config = {
        disko.devices.disk.main = {
          type = "disk";
          device = config.local.disk;
          content = {
            type = "gpt";
            partitions = {
              ESP = {
                size = "1G";
                type = "EF00";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "umask=0077" ];
                };
              };
              luks = {
                size = "100%";
                content = {
                  type = "luks";
                  name = "cryptroot";
                  settings.allowDiscards = true;
                  content = {
                    type = "btrfs";
                    extraArgs = [ "-f" ];
                    subvolumes =
                      let
                        opts = [
                          "compress=zstd"
                          "noatime"
                        ];
                      in
                      {
                        "/root" = {
                          mountpoint = "/";
                          mountOptions = opts;
                        };
                        "/nix" = {
                          mountpoint = "/nix";
                          mountOptions = opts;
                        };
                        "/persistent" = {
                          mountpoint = "/persistent";
                          mountOptions = opts;
                        };
                        "/swap" = {
                          mountpoint = "/.swapvol";
                          swap.swapfile.size = "4G";
                        };
                      };
                  };
                };
              };
            };
          };
        };

        fileSystems."/persistent".neededForBoot = true;
        services.btrfs.autoScrub = {
          enable = true;
          fileSystems = [ "/" ];
        };
      };
    };
}
