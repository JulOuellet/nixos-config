{
  config,
  pkgs,
  ...
}: let
  # Usage: waybar-bt-device <glyph> <icon-regex>
  # Shows <glyph> while a connected device's BlueZ icon matches <icon-regex>,
  # with each matching device's name and battery level in the tooltip.
  bt-device = pkgs.writeShellApplication {
    name = "waybar-bt-device";
    runtimeInputs = with pkgs; [bluez gawk gnused jq];
    text = ''
      glyph="$1"
      pattern="$2"
      lines=()

      while read -r _ mac _; do
        info=$(bluetoothctl info "$mac")
        icon=$(awk '/^\s*Icon:/ {print $2}' <<<"$info")
        [[ "$icon" =~ $pattern ]] || continue

        name=$(sed -n 's/^\s*Name: //p' <<<"$info")
        battery=$(sed -n 's/^\s*Battery Percentage: .*(\([0-9]*\))/\1%/p' <<<"$info")
        lines+=("$name: ''${battery:-battery unknown}")
      done < <(bluetoothctl devices Connected | grep '^Device')

      if [[ ''${#lines[@]} -eq 0 ]]; then
        echo '{"text": ""}'
      else
        tooltip=$(printf '%s\n' "''${lines[@]}")
        jq -cn --arg text "$glyph" --arg tooltip "''${tooltip%$'\n'}" '{$text, $tooltip}'
      fi
    '';
  };

  mkBtDevice = glyph: pattern: {
    exec = "${bt-device}/bin/waybar-bt-device '${glyph}' '${pattern}'";
    return-type = "json";
    interval = 5;
    on-click = "blueman-manager";
  };
in {
  programs.waybar = {
    enable = true;

    settings = [
      {
        layer = "top";
        position = "top";
        margin = "0 0 0 0";

        modules-left = ["hyprland/workspaces"];
        modules-center = ["clock"];
        modules-right = [
          "hyprland/language"
          "network"
          "group/bt"
          "pulseaudio"
          "pulseaudio/slider"
          "battery"
        ];

        battery = {
          interval = 10;

          format = "{capacity}% {icon}";
          format-charging = "{capacity}% ";
          format-icons = ["" "" "" "" ""];

          states = {
            warning = 20;
            critical = 10;
          };
        };

        pulseaudio = {
          format = "{icon}";
          format-muted = "";
          format-icons = {
            default = ["" "" ""];
          };

          tooltip = true;
          tooltip-format = "Volume: {volume}%";

          # on-click = "pactl set-sink-mute @DEFAULT_SINK@ toggle";
        };

        pulseaudio-slider = {
          max = 0;
          min = 100;
          orientation = "horizontal";
        };

        clock = {
          interval = 1;
          format = "{:%A %H:%M:%S}";
          tooltip-format = "{:%A, %B %d, %Y}";
        };

        bluetooth = {
          format = "󰂯";
          format-disabled = "󰂲";
          format-connected = "󰂱";
          tooltip-format-connected = "{device_enumerate}";
          on-click = "blueman-manager";
        };

        "group/bt" = {
          orientation = "horizontal";
          modules = [
            "bluetooth"
            "custom/bt-headset"
            "custom/bt-mouse"
          ];
        };

        "custom/bt-headset" = mkBtDevice "󰋋" "^audio-head";
        "custom/bt-mouse" = mkBtDevice "󰍽" "^input-mouse";

        "hyprland/language" = {
          format = "⌨ {}";
          format-en = "en";
          format-fr = "fr";
          tooltip-format = "Keyboard: {}";
        };

        network = {
          interval = 3;

          format-wifi = "{icon} {signalStrength}%";
          format-ethernet = "󰈀";
          format-disconnected = "󰤮";

          format-icons = [
            "󰤯" # 0-20%
            "󰤟" # 21-40%
            "󰤢" # 41-60%
            "󰤥" # 61-80%
            "󰤨" # 81-100%
          ];

          # Detailed Tooltips
          tooltip-format = "{ifname}: {ipaddr}/{cidr}";
          tooltip-format-wifi = "󰤨  {essid} ({signalStrength}%)\n󰩟 {ipaddr}/{cidr}\n󱂇 {gwaddr}";
          tooltip-format-ethernet = "󰈀 {ifname}\n󰩟 {ipaddr}/{cidr}";
          tooltip-format-disconnected = "󰤮  Disconnected";

          # on-click = "nm-connection-editor";
        };
      }
    ];

    style = builtins.readFile ./assets/style.css;
  };
}
