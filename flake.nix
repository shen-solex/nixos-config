{
  description = "My dendritic NixOS config";

  # No flake inputs on purpose: every dependency lives in ./.tack/pins.toml
  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) {
        overrides = args.tackOverrides or { };
      };
    in
    inputs.flake-parts.lib.mkFlake {
      # flake-parts reads self.inputs (for inputs' and perSystem pkgs),
      # which is empty here, so hand it the tack inputs.
      inputs = inputs // {
        self = self // {
          inherit inputs;
        };
      };
    } (inputs.import-tree ./modules);
}
