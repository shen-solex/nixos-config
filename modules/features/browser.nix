{
  flake.modules.nixos.browser = { pkgs, ... }: {
    programs.firefox = {
      enable = true;
      nativeMessagingHosts.packages = [ pkgs.keepassxc ];
    };
  };
}
