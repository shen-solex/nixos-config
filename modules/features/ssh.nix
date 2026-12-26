{
  flake.modules.nixos.ssh =
    { pkgs, ... }:
    {
      programs.ssh = {
        startAgent = true;
      };

      services.openssh = {
        enable = false;
        generateHostKeys = true;
      };
    };
}
