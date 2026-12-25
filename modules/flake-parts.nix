{ inputs, lib, ... }:
{
  imports = [ inputs.flake-parts.flakeModules.modules ];

  # might change to accomodate more users later
  options.local.user = lib.mkOption {
    type = lib.types.str;
    description = "Primary user name";
  };

  config = {
    local.user = "lhu";
    systems = [ "x86_64-linux" ];
    perSystem =
      { pkgs, ... }:
      {
        formatter = pkgs.nixfmt;
      };
  };
}
