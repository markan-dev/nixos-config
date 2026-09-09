{
  flake.homeModules.waybar = {
    config,
    lib,
    ...
  }: {
    options.prefs.waybar = {
      fontFamily = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.waybar;
    in {
      programs.waybar.style = with config.colorScheme.palette; ''
        #workspaces button {
          color: #${base07};
        }

        #workspaces button.active {
          color: #${base08};
        }

        #mpris {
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
          font-family: ${cfg.fontFamily};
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
