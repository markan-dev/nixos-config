{
  flake.homeModules.niri = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.niri = {
      layer-rules = lib.mkOption {};
      lockSession = lib.mkOption {};
      outputs = lib.mkOption {};
      startup = lib.mkOption {};
      window-rules = lib.mkOption {};
      workspaces = lib.mkOption {};
      xkb = lib.mkOption {};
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
    in {
      xdg = {
        portal = {
          extraPortals = [
            pkgs.xdg-desktop-portal-wlr
          ];
        };
      };

      wayland.windowManager.niri = {
        enable = true;

        settings = with config.lib.stylix.colors.withHashtag; {
          animations.off = {};
          cursor.hide-when-typing = {};
          gestures.hot-corners.off = {};
          hotkey-overlay.skip-at-startup = {};
          overview.workspace-shadow.off = {};
          prefer-no-csd = {};
          screenshot-path = "~/Pictures/Screenshots/%d-%m-%Y-%H%M%S.png";

          recent-windows = {
            open-delay-ms = 0;
            highlight = {
              corner-radius = 10;
              padding = 32;
            };
          };

          layout = {
            always-center-single-column = {};
            background-color = "transparent";
            focus-ring.off = {};
            gaps = 16;
            insert-hint.color = "${base01}80";
            struts.top = -16;

            border = {
              width = 1;
              active-color = base0D;
              inactive-color = base04;
              urgent-color = base08;
            };

            shadow = {
              on = {};
              spread = 2;
              softness = 8;
              offset._props = {
                x = 0;
                y = 0;
              };
              color = "#0007";
              inactive-color = "#0007";
            };

            tab-indicator = {
              width = 8;
              corner-radius = 4;
              gap = 4;
              gaps-between-tabs = 8;
              active-color = base09;
              inactive-color = base04;
              urgent-color = base08;
            };
          };

          input = {
            disable-power-key-handling = {};
            mouse.accel-speed = 0.5;

            focus-follows-mouse = {
              _props.max-scroll-amount = "25%";
            };

            touchpad = {
              tap = {};
              natural-scroll = {};
              accel-speed = 0.4;
            };

            keyboard = {
              numlock = {};
              repeat-delay = 200;
              repeat-rate = 25;
              xkb = cfg.xkb;
            };
          };

          switch-events = {
            lid-close.spawn = cfg.lockSession;
          };

          _children = lib.concatLists [
            (cfg.outputs |> lib.mapAttrsToList mkOutput)
            (cfg.workspaces |> map mkWorkspace)
            (cfg.layer-rules |> map (mkRule "layer"))
            (cfg.startup |> map mkStartup)
            (windowRules ++ cfg.window-rules |> map (mkRule "window"))
          ];
        };
      };
    };
  };
}
