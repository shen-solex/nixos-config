{
  self,
  inputs,
  config,
  ...
}:
let
  name = config.local.user;
in
{
  flake.modules.nixos.graphical =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      platform = pkgs.stdenv.hostPlatform.system;
    in
    {
      imports = [
        inputs.noctalia-greeter.nixosModules.default
        inputs.noctalia.nixosModules.default
        inputs.umbriel.nixosModules.default
      ];

      options.local.keyboard = lib.mkOption {
        type = lib.types.str;
        description = "Keyboard that evtest will read from";
      };

      config = {
        nix.settings = {
          extra-substituters = [ "https://noctalia.cachix.org" ];
          extra-trusted-public-keys = [
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          ];
        };

        fonts.packages = [
          pkgs.inter
        ];

        services.displayManager.noctalia-greeter = {
          enable = true;
          passwordless-sync-users = [ name ];
          settings = {
            appearance = {
              font_family = "Inter";
            };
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
        programs.umbriel.package = self.packages.${platform}.umbriel-wrapped;

        hjem.users.${name} = {
          imports = [
            inputs.noctalia.hjemModules.default
          ];

          programs.noctalia = {
            enable = true;
            systemd.enable = true;
            package = self.packages.${platform}.noctalia-wrapped.wrap { devices = [ config.local.keyboard ]; };
          };

          packages = [ pkgs.bibata-cursors ];
        };

        preservation.preserveAt."/persistent".users.${name}.directories = [ ".local/state/noctalia" ];
      };
    };

  perSystem =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      platform = pkgs.stdenv.hostPlatform.system;
    in
    {
      packages.noctalia-wrapped = inputs.wrappers.wrappers.noctalia.wrap (
        { config, lib, ... }: {
          options.devices = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            description = "Devices for evtest to read from";
          };

          config = {
            inherit pkgs;
            package = inputs.noctalia.packages.${platform}.default;
            settings = {
              config_version = 20;
              plugins = {
                enabled = [
                  "noctalia/bongocat"
                  "noctalia/umbriel-companion"
                ];
              };
              wallpaper = {
                enable = true;
                fill_mode = "crop";
                directory = "${inputs.wallpapers}/images";
              };
              idle = {
                behavior_order = [
                  "lock"
                  "screen-off"
                  "lock-and-suspend"
                ];
                behavior.lock = {
                  action = "lock";
                  enabled = false;
                  timeout = 600.0;
                };
                behavior.lock-and-suspend = {
                  action = "lock_and_suspend";
                  enabled = true;
                  timeout = 300.0;
                };
                behavior.screen-off = {
                  action = "screen_off";
                  enabled = false;
                  timeout = 660.0;
                };
              };
              bar = {
                default = {
                  center = [
                    "cat"
                    "audio_visualizer"
                    "media"
                  ];
                  concave_edge_corners = false;
                  end = [
                    "tray"
                    "network"
                    "volume"
                    "battery"
                    "notifications"
                    "clock"
                  ];
                  font_weight = 400;
                  margin_edge = 10;
                  margin_ends = "25%";
                  radius = 10;
                  start = [
                    "control-center"
                    "workspaces"
                    "active_window"
                    "bar"
                  ];
                  thickness = 40;
                  widget_spacing = 10;
                  dead_zone = {
                    actions = {
                      left = "panel-toggle wallpaper";
                    };
                  };
                };
              };
              battery = {
                warning_threshold = 20;
              };
              desktop_widgets = {
                schema_version = 2;
                widget_order = [
                  "desktop-widget-0000000000000001"
                  "desktop-widget-0000000000000002"
                  "desktop-widget-0000000000000003"
                ];
                grid = {
                  cell_size = 16;
                  major_interval = 4;
                  visible = true;
                };
                widget = {
                  desktop-widget-0000000000000001 = {
                    box_height = 96.0;
                    box_width = 240.0;
                    cx = 184.0;
                    cy = 988.0;
                    output = "eDP-1";
                    placement_height = 1080.0;
                    placement_width = 1920.0;
                    rotation = 0.0;
                    type = "clock";
                    settings = {
                      background = true;
                      background_color = "surface";
                      background_opacity = 0.75;
                      background_padding = 10;
                      background_radius = 12;
                      center_text = true;
                      circle = true;
                      clock_style = "digital";
                      color = "on_surface";
                      font_family = "";
                      format = "{:%H:%M}";
                      shadow = true;
                      show_seconds = true;
                      timezone = "";
                    };
                  };
                  desktop-widget-0000000000000002 = {
                    box_height = 0.0;
                    box_width = 0.0;
                    cx = 1770.0;
                    cy = 924.0;
                    output = "eDP-1";
                    placement_height = 1080.0;
                    placement_width = 1920.0;
                    rotation = 0.0;
                    type = "fancy_audio_visualizer";
                    settings = {
                      background = false;
                      primary_color = "primary_container";
                      secondary_color = "on_primary_container";
                      visualization_mode = "wave";
                    };
                  };
                  desktop-widget-0000000000000003 = {
                    box_height = 96.0;
                    box_width = 176.0;
                    cx = 152.0;
                    cy = 876.0;
                    output = "eDP-1";
                    placement_height = 1080.0;
                    placement_width = 1920.0;
                    rotation = 0.0;
                    type = "weather";
                    settings = {
                      background = true;
                      background_opacity = 0.75;
                      show_forecast = false;
                    };
                  };
                };
              };
              dock = {
                auto_hide = true;
                background_opacity = 0.9999999776482582;
                enabled = true;
                launcher_position = "start";
                reserve_space = false;
                show_dots = true;
              };
              location = {
                auto_locate = true;
              };
              lockscreen_widgets = {
                enabled = true;
                schema_version = 2;
                widget_order = [
                  "lockscreen-login-box@eDP-1"
                  "lockscreen-widget-0000000000000001"
                ];
                grid = {
                  cell_size = 16;
                  major_interval = 4;
                  visible = true;
                };
                widget = {
                  "lockscreen-login-box@eDP-1" = {
                    box_height = 196.0;
                    box_width = 810.0;
                    cx = 960.0;
                    cy = 898.0;
                    output = "eDP-1";
                    placement_height = 1080.0;
                    placement_width = 1920.0;
                    rotation = 0.0;
                    type = "login_box";
                    settings = {
                      background_color = "surface_container";
                      background_opacity = 0.88;
                      background_radius = 12.0;
                      center_password_text = false;
                      input_opacity = 1.0;
                      input_radius = 6.0;
                      layout = "regular";
                      show_caps_lock = true;
                      show_keyboard_layout = true;
                      show_login_button = true;
                      show_media = true;
                      show_media_controls = true;
                      show_password_reveal = true;
                      show_session_buttons = true;
                      show_unlock_hint = true;
                      show_weather = true;
                    };
                  };
                  lockscreen-widget-0000000000000001 = {
                    box_height = 128.0;
                    box_width = 288.0;
                    cx = 960.0;
                    cy = 220.0;
                    output = "eDP-1";
                    placement_height = 1080.0;
                    placement_width = 1920.0;
                    rotation = 0.0;
                    type = "clock";
                    settings = {
                      background = false;
                      clock_style = "digital";
                      shadow = true;
                    };
                  };
                };
              };
              notification = {
                background_opacity = 0.7499999832361937;
              };
              osd = {
                background_opacity = 0.7499999832361937;
                orientation = "vertical";
                position_vertical = "center_right";
              };
              shell = {
                font_family = "Inter";
                launch_apps_as_systemd_services = true;
                polkit_agent = true;
                greeter_sync.auto_sync = true;
                umbriel_audio_provider_enabled = true;
                umbriel_overview_close_on_launch_enabled = true;
                umbriel_overview_type_to_launch_enabled = true;
                launcher = {
                  app_grid = true;
                  layout = "startmenu";
                };
                panel = {
                  control_center_placement = "attached";
                  launcher_placement = "attached";
                  launcher_position = "auto";
                  session_placement = "floating";
                  session_position = "center";
                  wallpaper_placement = "floating";
                  wallpaper_position = "center";
                  transparency_mode = "soft";
                };
                screen_corners = {
                  enabled = true;
                };
                screenshot.annotate = true;
              };
              theme = {
                mode = "auto";
                source = "wallpaper";
                terminal_colors = "standard";
                wallpaper_scheme = "faithful";
                templates = {
                  builtin_ids = [
                    "gtk3"
                    "gtk4"
                    "kitty"
                    "umbriel"
                  ];
                };
              };
              widget = {
                active_window = {
                  max_length = 80;
                };
                audio_visualizer = {
                  capsule = true;
                  capsule_radius = 8;
                  show_when_idle = true;
                  width = 100;
                };
                bar = {
                  type = "noctalia/umbriel-companion:bar";
                };
                cat = {
                  type = "noctalia/bongocat:cat";
                  executable_path = lib.getExe pkgs.evtest;
                  audio_spectrum = true;
                  input_devices = config.devices;
                  tappy_mode = true;
                };
                clock = {
                  capsule = true;
                  capsule_fill = "primary";
                  capsule_padding = 10;
                  capsule_radius = 8;
                  color = "on_primary";
                };
                control-center = {
                  capsule = true;
                  capsule_fill = "primary_container";
                  capsule_radius = 8;
                  glyph = "umbriel";
                  icon_color = "on_primary_container";
                  actions.right = "panel-toggle launcher";
                };
                media = {
                  album_art_only = true;
                  circular_album_art = true;
                  rotate_album_art = true;
                };
                network = {
                  show_label = false;
                };
                workspaces = {
                  active_pill_size = 1.50;
                  empty_color = "surface";
                  focused_color = "surface_container_highest";
                  occupied_color = "surface_container_high";
                  style = "regular";
                };
              };
            };
          };
        }
      );

      packages.umbriel-wrapped = inputs.wrappers.wrappers.umbriel.wrap {
        inherit pkgs;
        package = inputs.umbriel.packages.${platform}.default;
        settings = {
          keybinds = {
            "Mod+1" = "workspace-switch --index 1";
            "Mod+2" = "workspace-switch --index 2";
            "Mod+3" = "workspace-switch --index 3";
            "Mod+4" = "workspace-switch --index 4";
            "Mod+5" = "workspace-switch --index 5";
            "Mod+6" = "workspace-switch --index 6";
            "Mod+7" = "workspace-switch --index 7";
            "Mod+8" = "workspace-switch --index 8";
            "Mod+9" = "workspace-switch --index 9";
            "Mod+Shift+1" = "window-move-to-workspace --index 1";
            "Mod+Shift+2" = "window-move-to-workspace --index 2";
            "Mod+Shift+3" = "window-move-to-workspace --index 3";
            "Mod+Shift+4" = "window-move-to-workspace --index 4";
            "Mod+Shift+5" = "window-move-to-workspace --index 5";
            "Mod+Shift+6" = "window-move-to-workspace --index 6";
            "Mod+Shift+7" = "window-move-to-workspace --index 7";
            "Mod+Shift+8" = "window-move-to-workspace --index 8";
            "Mod+Shift+9" = "window-move-to-workspace --index 9";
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
            "Mod+N" = "workspace-set-layout toggle";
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
            "Mod+Return" = "spawn kitty -1";
            "Mod+Space" = {
              action = "window-toggle-floating";
              repeat = false;
            };
            "Mod+R" = "spawn noctalia msg panel-toggle launcher";
            "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
            "Print" = {
              action = "spawn noctalia msg screenshot-region";
              repeat = false;
            };
            "Mod+Print" = {
              action = "spawn noctalia msg screenshot-window";
              repeat = false;
            };
            "Mod+Shift+Print" = {
              action = "spawn noctalia msg screenshot-all";
              repeat = false;
            };
            "Mod+Escape" = "spawn noctalia msg panel-toggle session";
            "Alt+Tab" = "spawn noctalia msg window-switcher hold";
            "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
            "XF86AudioRaiseVolume" = {
              action = "spawn noctalia msg volume-up";
              allow_when_locked = true;
            };
            "XF86AudioLowerVolume" = {
              action = "spawn noctalia msg volume-down";
              allow_when_locked = true;
            };
            "XF86AudioMute" = {
              action = "spawn noctalia msg volume-mute";
              allow_when_locked = true;
            };
            "XF86AudioPlay" = {
              action = "spawn noctalia msg media toggle";
              allow_when_locked = true;
            };
            "XF86AudioNext" = {
              action = "spawn noctalia msg media next";
              allow_when_locked = true;
            };
            "XF86AudioPrev" = {
              action = "spawn noctalia msg media previous";
              allow_when_locked = true;
            };
            "XF86MonBrightnessUp" = {
              action = "spawn noctalia msg brightness-up";
              allow_when_locked = true;
            };
            "XF86MonBrightnessDown" = {
              action = "spawn noctalia msg brightness-down";
              allow_when_locked = true;
            };
          };
          input.cursor = {
            theme = "Bibata-Modern-Ice";
            size = 24;
          };
          appearance = {
            prefer_no_csd = true;
            border_width = 3;
            corner_radius = 8;
            blur = {
              enabled = true;
              optimized = true;
              passes = 2;
              radius = 3;
              noise = 0.02;
              brightness = 0.9;
              contrast = 0.9;
              saturation = 1.1;
            };
          };
          layer_rule = [
            {
              match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";
              blur = true;
              blur_ignore_alpha = 0.6;
              blur_optimized = false;
            }
          ];
          window_rule = [
            {
              blur = true;
              blur_optimized = true;
            }
            {
              match.app_id = "^dev.noctalia.Noctalia$";
              default_floating = true;
            }
            {
              match.is_focused = false;
              opacity = 0.75;
              border_width = 0;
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
