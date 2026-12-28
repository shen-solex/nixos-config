{ self, inputs, config, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.graphical = { config, pkgs, ... }: {
    imports = [
      inputs.noctalia-greeter.nixosModules.default
      inputs.noctalia.nixosModules.default
      inputs.umbriel.nixosModules.default
    ];

    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };

    fonts.packages = [
      pkgs.inter
    ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
          path = pkgs.bibata-cursors;
        };
      };
    };

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    programs.umbriel.enable = true;

    hjem.users.${name} = {
      imports = [
        inputs.noctalia.hjemModules.default
        inputs.umbriel.hjemModules.default
      ];

      programs.noctalia = {
        enable = true;
        systemd.enable = true;
      };

      programs.umbriel = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.umbriel-wrapped;
      };
    };
  };

  perSystem = { pkgs, lib, ... }: 
  let
    foot = self.packages.${pkgs.stdenv.hostPlatform.system}.foot-wrapped;
  in
  {
    packages.umbriel-wrapped = inputs.wrappers.wrappers.umbriel.wrap {
      inherit pkgs;
      package = inputs.umbriel.packages.default;
      settings = {
        keybinds = {
          "Mod+Shift+H" = "window-move-left";
          "Mod+Shift+J" = "window-move-down";
          "Mod+Shift+K" = "window-move-up";
          "Mod+Shift+L" = "window-move-right";
          "Mod+Shift+Left" = "column-move-left";
          "Mod+Shift+Right" = "column-move-right";
          "Mod+Shift+Up" = "window-focus-next";
          "Mod+Shift+Down" = "window-focus-previous";
          "Mod+Left" = "window-consume-or-expel-left";
          "Mod+Right" = "window-consume-or-expel-right";
          "Mod+Up" = "column-focus-tab-next";
          "Mod+Down" = "column-focus-tab-previous";
          "Mod+Return" = "spawn ${foot}/bin/footclient";
          "Mod+Space" = { action = "window-toggle-floating"; repeat = false; };
          "Mod+R" = "spawn noctalia msg panel-toggle launcher";
          "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
          "Print" = { action = "spawn noctalia msg screenshot-region"; repeat = false; };
          "Mod+Escape" = "spawn noctalia msg panel-toggle session";
          "Alt+Tab" = "spawn noctalia msg window-switcher hold";
          "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
          "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up"; allow_when_locked = true; };
          "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down"; allow_when_locked = true; };
          "XF86AudioMute" = { action = "spawn noctalia msg volume-mute"; allow_when_locked = true; };
          "XF86AudioPlay" = { action = "spawn noctalia msg media toggle"; allow_when_locked = true; };
          "XF86AudioNext" = { action = "spawn noctalia msg media next"; allow_when_locked = true; };
          "XF86AudioPrev" = { action = "spawn noctalia msg media previous"; allow_when_locked = true; };
          "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up"; allow_when_locked = true; };
          "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down"; allow_when_locked = true; };
        };
        appearance = {
          border_width = 2;
          corner_radius = 4;
        };
        window_rule = [
          {
            match.is_focused = false;
            opacity = 0.8;
            blur = true;
          }
          {
            match.is_focused = true;
            opacity = 1.0;
            blur = false;
          }
        ];
      };
      includeOptional = ''
        [
          "~/.config/umbriel/noctalia.toml",
        ]
      '';
    };
  };
}
