{
  lib,
  pkgs,
  ...
}: let
  bindWith = flags: keys: action: args: let
    arg = lib.optionalString (args != null) (lib.generators.toLua {multiline = false;} args);
  in {
    _args = [keys (lib.generators.mkLuaInline "hl.dsp.${action}(${arg})")] ++ lib.optional (flags != {}) flags;
  };
  bind = bindWith {};
  exec = keys: command: bind keys "exec_cmd" command;
  mouse = bindWith {mouse = true;};
  resize = key: x: y:
    bindWith {repeating = true;} key "window.resize" {
      inherit x y;
      relative = true;
    };
in {
  imports = [
    ./waybar.nix
    ./walker.nix
    ./terminal/kitty.nix
    ./terminal/zsh.nix
    ./terminal/fastfetch.nix
    ./hyprlock.nix
    ./zen.nix
    ./hyprpaper.nix
  ];

  home.packages = with pkgs; [
    brightnessctl
    pamixer
    hyprshot
    wl-clipboard
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    settings = {
      config = {
        input = {
          kb_layout = "us,ca";
          kb_variant = ",fr";
          kb_options = "grp:win_space_toggle";
        };

        general = {
          gaps_in = 5;
          gaps_out = 10;
          border_size = 0;
        };

        decoration = {
          active_opacity = 1.0;
          inactive_opacity = 0.7;
          rounding = 8;
        };

        cursor.no_hardware_cursors = true;
      };

      monitor = [
        {
          output = "eDP-1";
          mode = "1920x1080@60";
          position = "0x0";
          scale = 1.2;
        }
        {
          output = "DP-1";
          mode = "2560x1440@144";
          position = "1600x0";
          scale = 1;
        }
        {
          output = "HDMI-A-2";
          mode = "1920x1080@60";
          position = "4160x0";
          scale = 1;
          transform = 3;
        }
      ];

      on._args = [
        "hyprland.start"
        (lib.generators.mkLuaInline ''
          function()
            hl.exec_cmd("hyprlock")
            hl.exec_cmd("waybar")
          end
        '')
      ];

      bind =
        [
          (exec "SUPER + RETURN" "kitty")
          (exec "SUPER + W" "zen-beta")
          (exec "SUPER + D" "walker")
          (exec "SUPER + L" "hyprlock")
          (bind "SUPER + Q" "window.close" null)
          (bind "SUPER + F" "window.float" {action = "toggle";})
          (bind "SUPER + S" "submap" "resize")

          (mouse "SUPER + mouse:272" "window.drag" null)
          (mouse "SUPER + mouse:273" "window.resize" null)

          (exec "XF86MonBrightnessUp" "brightnessctl set +10%")
          (exec "XF86MonBrightnessDown" "brightnessctl set 10%-")
          (exec "XF86AudioRaiseVolume" "pamixer -i 5")
          (exec "XF86AudioLowerVolume" "pamixer -d 5")
          (exec "XF86AudioMute" "pamixer -t")

          (exec "F12" "hyprshot -m region --clipboard")
          (exec "SHIFT + F12" "hyprshot -m window --clipboard")
          (exec "CONTROL + F12" "hyprshot -m output --clipboard")
        ]
        ++ lib.concatMap (direction: [
          (bind "SUPER + ${direction}" "focus" {inherit direction;})
          (bind "SUPER + SHIFT + ${direction}" "window.swap" {inherit direction;})
        ]) ["left" "right" "up" "down"]
        ++ lib.concatMap (workspace: let
          key = "code:${toString (workspace + 9)}";
        in [
          (bind "SUPER + ${key}" "focus" {inherit workspace;})
          (bind "SUPER + SHIFT + ${key}" "window.move" {inherit workspace;})
        ]) (lib.range 1 9);
    };

    submaps.resize.settings.bind = [
      (resize "right" 10 0)
      (resize "left" (-10) 0)
      (resize "up" 0 (-10))
      (resize "down" 0 10)
      (bind "escape" "submap" "reset")
    ];
  };
}
