{
  config,
  pkgs,
  ...
}: {
  services.mako = {
    enable = true;

    settings = {
      default-timeout = 5000; # 5 seconds
      font = "JetBrainsMono Nerd Font 10";
      border-size = 1;
      border-radius = 8;
      icon-border-radius = 8;
      padding = 12;
      margin = 10;
    };
  };
}
