{ inputs, ... }:
{
  flake.modules.nixos.ephemeral = {
    imports = [ inputs.preservation.nixosModules.preservation ];

    # On every boot: set the old root aside and start with an empty one.
    # The last 10 roots stay in the btrfs "old_roots" directory as a safety net.
    boot.initrd.systemd.services.rollback-root = {
      description = "Create a fresh btrfs root subvolume";
      wantedBy = [ "initrd.target" ];
      requires = [ "dev-mapper-cryptroot.device" ];
      after = [
        "dev-mapper-cryptroot.device"
        "systemd-hibernate-resume.service"
      ];
      before = [ "sysroot.mount" ];
      unitConfig.DefaultDependencies = "no";
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /btrfs_tmp
        mount -t btrfs -o subvol=/ /dev/mapper/cryptroot /btrfs_tmp

        if [[ -e /btrfs_tmp/root ]]; then
          mkdir -p /btrfs_tmp/old_roots
          mv /btrfs_tmp/root "/btrfs_tmp/old_roots/$(date +%Y-%m-%d_%H-%M-%S)"
        fi

        shopt -s nullglob
        old=(/btrfs_tmp/old_roots/*)
        for ((i = 0; i < ''${#old[@]} - 10; i++)); do
          btrfs subvolume delete --recursive "''${old[i]}"
        done

        btrfs subvolume create /btrfs_tmp/root
        umount /btrfs_tmp
      '';
    };

    # System-wide state. Feature-specific state lives next to its feature.
    preservation = {
      enable = true;
      preserveAt."/persistent" = {
        directories = [
          {
            directory = "/var/lib/nixos"; # stable uid/gid allocation
            inInitrd = true;
          }
          "/var/log"
          "/var/lib/systemd/coredump"
          "/var/lib/systemd/timers"
          "/var/lib/systemd/backlight"
          "/var/lib/systemd/rfkill"
          "/etc/ssh"
          {
            directory = "/var/lib/sbctl";
            mode = "0700";
          }
          "/var/lib/auto-cryptenroll"
          {
            directory = "/var/lib/noctalia-greeter";
            user = "greeter";
            group = "greeter";
            mode = "0750";
          }
        ];
        files = [
          {
            file = "/etc/machine-id";
            inInitrd = true;
          }
        ];
      };
    };

    # the machine-id is already persistent, so there is nothing to commit
    systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];
  };
}
