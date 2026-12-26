{
  flake.modules.nixos.ssh = {
    programs.ssh = {
      startAgent = true;
    };

    services.openssh = {
      enable = false;
      generateHostKeys = true;
    };
  };
}
