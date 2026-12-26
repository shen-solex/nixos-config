{ inputs, ... }:
{
  flake.modules.nixos.secrets = {
    imports = [ inputs.nix-secrets.nixosModules.default ];

    security.nix-secrets = {
      enable = true;
      storage = inputs.secrets.outPath + "/src";
      identityPaths = [
        "/etc/ssh/ssh_host_ed25519_key"
      ];
      recipientAliases = {
        cookie = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDTSA3opvhN7u51/ZPhm2hTBxiFyIWivCZRLUOuWNAHF";
        all = [ "cookie" ];
      };
    };
  };
}
