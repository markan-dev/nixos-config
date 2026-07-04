{self, ...}: {
  flake.homeModules.waybar = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      waybar = {
        audioController = lib.mkOption {};
        bluetoothCli = lib.mkOption {};
        calendar = lib.mkOption {};
        networkManager = lib.mkOption {};
      };
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.waybar;
    in {
      programs.waybar = {
        enable = true;

        settings = {
          mainBar = {
            modules-left = [
              "niri/workspaces"
            ];

            modules-center = [
              "niri/window"
            ];

            modules-right = [
              "tray"
              "network"
              "bluetooth"
              "backlight"
              "pulseaudio"
              "battery"
              "clock"
            ];

            "niri/workspaces" = {
              format = "{index}  {icon}";
              format-icons = {
                default = "  ";
                active = "  ";
              };
            };

            "niri/window" = {
              separate-outputs = true;
              max-length = 50;
              tooltip = false;
            };

            tray = {
              spacing = 16;
            };

            network = {
              format-wifi = "󰤨    {signalStrength}%";
              format-ethernet = "  ";
              format-disabled = "󰤭  ";
              format-disconnected = "󰤯  ×";
              max-length = 20;
              on-click = cfg.networkManager;
              tooltip-format = "{essid}";
            };

            bluetooth = {
              format-on = "󰂯×";
              format-connected = " ";
              format-connected-battery = "   {device_battery_percentage}%";
              format-off = "󰂯  off";
              format-disabled = "󰂲";
              on-click = cfg.bluetoothCli;
              tooltip-format = "{device_alias}";
            };

            backlight = {
              format = "{icon}   {percent}%";
              format-icons = [
                ""
                ""
                ""
                ""
                ""
              ];
              on-scroll-up = "${lib.getExe pkgs'.change-brightness} 10";
              on-scroll-down = "${lib.getExe pkgs'.change-brightness} -10";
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
              on-scroll-up = "${lib.getExe pkgs'.change-volume} 5";
              on-scroll-down = "${lib.getExe pkgs'.change-volume} -5";
              on-click = cfg.audioController;
              tooltip-format = "{desc}";
            };

            battery = {
              states.critical = 10;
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
              tooltip-format = "{time}";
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
                  today = "<span color='#${base08}'>{}</span>";
                };
              };
              on-click = cfg.calendar;
              actions = {
                on-scroll-up = "shift_up";
                on-scroll-down = "shift_down";
              };
            };
          };
        };
      };
    };
  };
}
