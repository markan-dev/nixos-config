{
  flake.homeModules.niri = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.niri = {
      layer-rules = lib.mkOption {};
      outputs = lib.mkOption {};
      startup = lib.mkOption {};
      wallpaper = lib.mkOption {};
      window-rules = lib.mkOption {};
      workspaces = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.niri;

      mkStartup = cmd: {
        spawn-sh-at-startup._args = [cmd];
      };

      mkRule = type: {
        matches ? [],
        rules,
      }: {
        "${type}-rule"._children = lib.concatLists [
          (matches |> map (predicate: {match._props = predicate;}))
          [rules]
        ];
      };

      mkWindowRule = mkRule "window";
      mkLayerRule = mkRule "layer";

      mkWorkspace = {
        name,
        output,
      }: {
        workspace = {
          _args = [name];
          open-on-output = output;
        };
      };

      mkOutput = name: {
        position ? {
          x = 0;
          y = 0;
        },
        focus ? false,
        mode ? "",
      }: {
        output =
          {
            _args = [name];
            position._props = position;
            inherit mode;
          }
          // lib.optionalAttrs focus {
            focus-at-startup = {};
          };
      };

      windowRules = [
        {
          rules = {
            geometry-corner-radius = 10;
            clip-to-geometry = true;
            draw-border-with-background = false;
          };
        }
        {
          matches = [
            {app-id = "at.yrlf.wl_mirror";}
          ];
          rules.open-fullscreen = true;
        }
      ];

      layerRules = [
        {
          matches = [
            {namespace = "wallpaper";}
          ];
          rules.place-within-backdrop = true;
        }
      ];

      startup = [
        "${lib.getExe pkgs.wl-clip-persist} --clipboard regular"
        "${lib.getExe pkgs.swaybg} -i ${cfg.wallpaper} -m fill"
      ];
    in {
      home.packages = with pkgs; [
        wl-clipboard
      ];

      wayland.windowManager.niri = {
        enable = true;

        settings = with config.colorScheme.palette; {
          prefer-no-csd = {};
          hotkey-overlay.skip-at-startup = {};
          screenshot-path = "~/Pictures/Screenshots/%d-%m-%Y-%H%M%S.png";
          gestures.hot-corners.off = {};

          recent-windows = {
            open-delay-ms = 0;
            highlight = {
              corner-radius = 10;
              padding = 32;
            };
          };

          layout = {
            gaps = 16;
            background-color = "transparent";
            always-center-single-column = {};

            focus-ring.off = {};

            border = {
              width = 2;
              active-color = "#${base0D}";
              inactive-color = "#${base04}";
              urgent-color = "#${base08}";
            };

            tab-indicator = {
              width = 8;
              corner-radius = 4;
              gap = 4;
              gaps-between-tabs = 8;
              active-color = "#${base09}";
              inactive-color = "#${base04}";
              urgent-color = "#${base08}";
            };

            insert-hint = {
              color = "#${base01}80";
            };

            struts = {
              top = -16;
            };
          };

          cursor = {
            hide-when-typing = {};
          };

          input = {
            disable-power-key-handling = {};

            focus-follows-mouse = {
              _props.max-scroll-amount = "25%";
            };

            mouse = {
              accel-speed = 0.5;
            };

            touchpad = {
              tap = {};
              accel-speed = 0.4;
            };

            keyboard = {
              numlock = {};
              repeat-rate = 25;
              repeat-delay = 200;

              xkb = {
                layout = "pl";
                options = "caps:escape";
              };
            };
          };

          animations.off = {};

          _children = lib.concatLists [
            (cfg.layer-rules ++ layerRules |> map mkLayerRule)
            (cfg.outputs |> lib.mapAttrsToList mkOutput)
            (cfg.startup ++ startup |> map mkStartup)
            (cfg.window-rules ++ windowRules |> map mkWindowRule)
            (cfg.workspaces |> map mkWorkspace)
          ];
        };
      };
    };
  };
}
