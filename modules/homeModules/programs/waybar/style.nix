{
  flake.homeModules.waybar = {
    config,
    lib,
    ...
  }: {
    options.prefs.waybar = {
      fontFamily = lib.mkOption {};
    };

    config = {
      programs.waybar.style = with config.lib.stylix.colors.withHashtag;
        lib.mkAfter ''
          #workspaces button {
            color: ${base07};
          }

          #window {
            font-family: "JetBrainsMonoNL Nerd Font"
          }

          #workspaces button.active {
            color: ${base08};
            border: none;
          }

          #mpris {
            color: ${base0C};
          }

          #network {
            color: ${base0E};
          }

          #bluetooth {
            color: ${base0D};
          }

          #backlight {
            color: ${base0A};
          }

          #pulseaudio {
            color: ${base0B};
          }

          #battery {
            color: ${base08};
          }

          #clock {
            color: ${base09};
          }

          button {
            padding: 0;
            border: none;
            outline: none;
            background: none;
            transition: none;
            text-shadow: none;
          }

          #waybar, tooltip {
            background: none;
            border: none;
          }

          tooltip label {
            padding: 6px 10px;
          }

          #waybar > *, tooltip label {
            color: ${base07};
            font-weight: bold;
            font-size: 16px;
            background-color: ${base00};
            border-radius: 10px;
            border: 1px solid ${base04};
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
