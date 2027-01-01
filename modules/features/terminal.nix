{
  self,
  config,
  inputs,
  ...
}:
let
  name = config.local.user;
  home = "/home/${name}";
in
{
  flake.modules.nixos.terminal =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      kitty = self.packages.${pkgs.stdenv.hostPlatform.system}.kitty-wrapped;
    in
    {
      fonts.packages = [
        pkgs.nerd-fonts.jetbrains-mono
      ];

      hjem.users.${name} = {
        enable = true;
        packages = [
          kitty
          pkgs.eza
          pkgs.zoxide
          pkgs.trash-cli
        ];
        systemd.services.kitty = {
          description = "Fast, feature-rich, GPU based terminal emulator";
          wantedBy = [ "graphical-session.target" ];
          partOf = [ "graphical-session.target" ];
          after = [ "graphical-session.target" ];
          enableDefaultPath = false;
          serviceConfig = {
            ExecStart = "${lib.getExe kitty} --single-instance --start-as=hidden";
            Restart = "always";
          };
        };
      };

      preservation.preserveAt."/persistent".users.${name}.directories = [ ".local/share/zsh/chpwd-recent-dirs" ];
    };

  perSystem = { pkgs, lib, self', ... }: {
    packages.kitty-wrapped = inputs.wrappers.wrappers.kitty.wrap {
      inherit pkgs;
      font.name = "JetBrainsMono Nerd Font";
      font.size = 12;
      keybindings = {
        "ctrl+shift+minus" = "launch --cwd=current --location=hsplit";
        "ctrl+shift+slash" = "launch --cwd=current --location=vsplit";
      };
      settings = {
        shell = (lib.getExe self'.packages.zsh-wrapped);
        shell_integration = "disabled";
        enabled_layouts = "splits, fat, grid, horizontal, splits, stack, tall, vertical";
        cursor_trail = 1;
        include = "~/.config/kitty/themes/noctalia.conf";
      };
    };

    packages.zsh-wrapped = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;
      hmSessionVariables = null;
      zshrc.content = ''
        source ${pkgs.zsh-autocomplete}/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
        source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
        source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
        if test -n "$KITTY_INSTALLATION_DIR"; then
            export KITTY_SHELL_INTEGRATION="enabled"
            autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
            kitty-integration
            unfunction kitty-integration
        fi
        eval "$(${lib.getExe pkgs.starship} init zsh)"
        eval "$(${lib.getExe pkgs.zoxide} init zsh)"
        source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
      '';
    };
  };
}
