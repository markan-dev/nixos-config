{
  flake.homeModules.waybar = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.waybar = {
      audioMixer = lib.mkOption {};
      bluetoothManager = lib.mkOption {};
      brightnessDown = lib.mkOption {};
      brightnessUp = lib.mkOption {};
      networkManager = lib.mkOption {};
      volumeDown = lib.mkOption {};
      volumeUp = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.waybar;
    in {
      stylix.targets.waybar.enable = false;
      user-service.waybar = lib.getExe pkgs.waybar;

      home.packages = with pkgs; [
        playerctl
      ];

      programs.waybar = {
        enable = true;
        settings.mainBar = {
          margin = "16";

          modules-left = [
            "niri/workspaces"
          ];

          modules-center = [
            "niri/window"
          ];

          modules-right = [
            "tray"
            "mpris"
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

          mpris = {
            format = "{status_icon}   {title}";
            format-stopped = "   Stopped";
            status-icons = {
              playing = "";
              paused = "";
            };
            ignored-players = ["firefox"];
            tooltip-format = "{title} - {artist}";
            enable-tooltip-len-limits = true;
            max-length = 30;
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
            on-click = cfg.bluetoothManager;
            tooltip-format = "{device_alias}";
            max-length = 20;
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
            on-scroll-up = cfg.brightnessUp;
            on-scroll-down = cfg.brightnessDown;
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
            on-scroll-up = cfg.volumeUp;
            on-scroll-down = cfg.volumeDown;
            on-click = cfg.audioMixer;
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
              format = with config.lib.stylix.colors.withHashtag; {
                months = "<span color='${base07}'>{}</span>";
                days = "<span color='${base06}'>{}</span>";
                weekdays = "<span color='${base09}'>{}</span>";
                today = "<span color='${base08}'>{}</span>";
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
  };
}
