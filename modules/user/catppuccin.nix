{
  config,
  pkgs,
  catppuccin,
  ...
}: {
  imports = [
    catppuccin.homeModules.catppuccin
  ];

  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "frappe";

    hyprland.enable = false;
    nvim.enable = false;
    swaync.enable = false;
  };
}
