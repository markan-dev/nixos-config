{
  self,
  inputs,
  ...
}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    openInTerminal = cmd:
      lib.concatStringsSep " " [(lib.getExe pkgs.ghostty) "-e" cmd];
  in {
    packages.waybar = inputs.wrapper-modules.wrappers.waybar.wrap {
      inherit pkgs;

      settings = {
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
          on-click = openInTerminal (lib.getExe pkgs.impala);
          tooltip-format = "{essid}";
        };

        bluetooth = {
          format-on = "󰂯×";
          format-connected = " ";
          format-connected-battery = "   {device_battery_percentage}%";
          format-off = "󰂯  off";
          format-disabled = "󰂲";
          on-click = openInTerminal (lib.getExe pkgs.bluetui);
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
          on-click = openInTerminal (lib.getExe pkgs'.wiremix);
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
            format = with inputs.nix-colors.colorSchemes.onedark.palette; {
              months = "<span color='#${base07}'>{}</span>";
              days = "<span color='#${base06}'>{}</span>";
              weekdays = "<span color='#${base09}'>{}</span>";
              today = "<span color='#${base08}'>{}</span>";
            };
          };
          actions = {
            on-scroll-up = "shift_up";
            on-scroll-down = "shift_down";
          };
        };
      };
      "style.css".content = with inputs.nix-colors.colorSchemes.onedark.palette; ''
        #workspaces button {
          color: #${base07};
        }

        #workspaces button.active {
          color: #${base08};
        }

        #window {
          color: #${base0C};
        }

        #network {
          color: #${base0E};
        }

        #bluetooth {
          color: #${base0D};
        }

        #backlight {
          color: #${base0A};
        }

        #pulseaudio {
          color: #${base0B};
        }

        #battery {
          color: #${base08};
        }

        #clock {
          color: #${base09};
        }

        button {
          padding: 0;
          border: none;
          outline: none;
          background: none;
          transition: none;
          text-shadow: none;
        }

        #waybar {
          background: none;
        }

        #waybar > * {
          margin: 16px;
        }

        #waybar > *, tooltip {
          color: #${base07};
          font-family: "JetBrainsMono Nerd Font";
          font-weight: bold;
          font-size: 16px;
          background-color: #${base01};
          border-radius: 10px;
          border: 2px solid #${base04};
        }

        .modules-left,
        .modules-center,
        .modules-right {
          padding: 5px 8px;
        }

        .modules-left button,
        #window,
        .modules-right .module {
          margin: 0 8px;
        }
      '';
    };
  };
}
