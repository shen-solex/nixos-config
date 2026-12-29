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
    programs.umbriel.package = self.packages.${pkgs.stdenv.hostPlatform.system}.umbriel-wrapped;

    hjem.users.${name} = {
      imports = [
        inputs.noctalia.hjemModules.default
      ];

      programs.noctalia = {
        enable = true;
        systemd.enable = true;
      };

      packages = [ pkgs.bibata-cursors ];
    };
  };

  perSystem = { pkgs, lib, ... }: {
    packages.umbriel-wrapped = inputs.wrappers.wrappers.umbriel.wrap {
      inherit pkgs;
      package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
      settings = {
        keybinds = {
          "Mod+H" = "window-focus-left";
          "Mod+J" = "window-focus-down";
          "Mod+K" = "window-focus-up";
          "Mod+L" = "window-focus-right";
          "Mod+Shift+H" = "window-move-left";
          "Mod+Shift+J" = "window-move-down";
          "Mod+Shift+K" = "window-move-up";
          "Mod+Shift+L" = "window-move-right";
          "Mod+Shift+Left" = "column-move-left";
          "Mod+Shift+Right" = "column-move-right";
          "Mod+Shift+Up" = "window-focus-next";
          "Mod+Shift+Down" = "window-focus-previous";
          "Mod+Left" = "window-consume-from-left";
          "Mod+Right" = "window-consume-from-right";
          "Mod+Up" = "column-focus-tab-next";
          "Mod+Down" = "column-focus-tab-previous";
          "Mod+T" = "column-toggle-tabbed";
          "Mod+C" = "window-cycle-primary-extent";
          "Mod+Minus" = "window-modify-primary-extent -0.1";
          "Mod+Equal" = "window-modify-primary-extent +0.1";
          "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
          "Mod+Shift+Equal" = "window-modify-secondary-extent +0.1";
          "Mod+O" = "overview-toggle";
          "Mod+Shift+O" = "overview-toggle spread";
          "Mod+S" = "scratchpad-toggle";
          "Mod+Shift+S" = "window-toggle-scratchpad";
          "Mod+F" = "window-toggle-maximize";
          "F11" = "window-toggle-fullscreen";
          "Mod+W" = "window-minimize";
          "Mod+Shift+W" = "window-restore-minimized";
          "Mod+Q" = "window-close";
          "Mod+Slash" = "cheatsheet-toggle";
          "Mod+Return" = "spawn footclient";
          "Mod+Space" = { action = "window-toggle-floating"; repeat = false; };
          "Mod+R" = "spawn noctalia msg panel-toggle launcher";
          "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
          "Print" = { action = "spawn noctalia msg screenshot-region"; repeat = false; };
          "Mod+Print" = { action = "spawn noctalia msg screenshot-window"; repeat = false; };
          "Mod+Shift+Print" = { action = "spawn noctalia msg screenshot-all"; repeat = false; };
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
        input.cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
        };
        appearance = {
          border_width = 2;
          corner_radius = 4;
        };
        window_rule = [
          {
            match.is_focused = false;
            opacity = 0.8;
          }
          {
            match.is_focused = true;
            opacity = 1.0;
          }
        ];
      };
      includeOptional = [
        "~/.config/umbriel/noctalia.toml"
      ];
    };
  };
}
