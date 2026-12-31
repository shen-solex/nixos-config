{
  flake.modules.nixos.browser = {
    programs.firefox = {
      enable = true;
      nativeMessagingHosts.packages = [ pkgs.keepassxc ];
    };
  };
}
