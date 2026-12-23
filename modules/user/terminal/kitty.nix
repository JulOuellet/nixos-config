{
  config,
  pkgs,
  ...
}: {
  programs.kitty = {
    enable = true;

    package = config.lib.nixGL.wrappers.mesa pkgs.kitty;

    font.name = "JetBrainsMono Nerd Font";

    settings = {
      window_padding_width = 5;
      remember_window_size = false;

      "map ctrl+equal" = "change_font_size all +1.0";
      "map ctrl+minus" = "change_font_size all -1.0";
      "map ctrl+0" = "change_font_size all 0";
    };
  };
}
