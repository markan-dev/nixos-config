{
  lib,
  config,
  osConfig,
  ...
}:
let
  cfg = config.custom.programs.waybar;
  cmd = config.custom.global.cmd;
  battery = osConfig.custom.battery;
in
{
  config = lib.mkIf cfg.enable {
    programs.waybar.settings = {
      mainBar = {
        layer = "bottom";

        modules-left = [
          "hyprland/workspaces"
        ];

        modules-center = [
          "hyprland/window"
        ];

        modules-right = [
          "network"
          "bluetooth"
          "backlight"
          "pulseaudio"
          "battery"
          "clock"
        ];

        "hyprland/workspaces" = {
          format = "{name}  {icon}";
          format-icons = {
            default = "  ";
            active = "  ";
          };
          max-length = 50;
        };

        "hyprland/window" = {
          separate-outputs = true;
          max-length = 50;
          tooltip = false;
        };

        network = {
          format-wifi = "󰤨    {signalStrength}%";
          format-ethernet = "  ";
          format-disabled = "󰤭  ";
          format-disconnected = "󰤯  ×";
          max-length = 20;
          on-click = cmd.networkManager;
          tooltip = false;
        };

        bluetooth = {
          format-on = " ×";
          format-connected = " ";
          format-connected-battery = "   {device_battery_percentage}%";
          format-off = "   off";
          format-disabled = "󰂲";
          on-click = cmd.bluetoothCli;
          tooltip = false;
        };

        backlight = {
          format = "{icon} {percent}%";
          format-icons = [
            ""
            ""
            ""
            ""
            ""
          ];
          on-scroll-up = cmd.increaseBrightness;
          on-scroll-down = cmd.decreaseBrightness;
          tooltip = false;
        };

        pulseaudio = {
          format = "{icon}{volume}%";
          format-muted = "  ";
          format-icons = [
            "  "
            "   "
            "      "
          ];
          on-scroll-up = cmd.increaseVolume;
          on-scroll-down = cmd.decreaseVolume;
          on-click = cmd.audioController;
          tooltip = false;
        };

        battery = {
          states.critical = battery.criticalCapacity;
          full-at = battery.maxCapacity or 100;
          format = "{icon}  {capacity}%";
          format-charging = "{icon}󱐋  {capacity}%";
          format-critical = "󰂎!";
          format-icons = {
            default = [
              "󰂎"
              "󰁺"
              "󰁻"
              "󰁼"
              "󰁽"
              "󰁾"
              "󰁿"
              "󰂀"
              "󰂁"
              "󰂂"
              "󰁹"
            ];
            plugged = "";
          };
          interval = 5;
          tooltip = false;
        };

        clock = {
          format = "󰥔 {:%H:%M}";
          tooltip-format = "<tt>{calendar}</tt>";
          calendar = {
            mode = "month";
            format = with config.colorScheme.palette; {
              months = "<span color='#${base07}'>{}</span>";
              days = "<span color='#${base06}'>{}</span>";
              weekdays = "<span color='#${base09}'>{}</span>";
              today = "<span color='#${base08}'><u>{}</u></span>";
            };
          };
          actions = {
            on-scroll-up = "shift_up";
            on-scroll-down = "shift_down";
          };
        };
      };
    };
  };
}
