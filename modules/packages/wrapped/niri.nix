{
  self,
  inputs,
  ...
}: {
  perSystem = {
    pkgs,
    lib,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    externalScreen = "Samsung Electric Company LS27AG30x H4PWB00182";

    mkWorkspaces = builtins.mapAttrs (_: output: {open-on-output = output;});

    mkMonitors = builtins.mapAttrs (_: {
      position,
      mode,
      focus ? false,
    }:
      lib.mergeAttrsList [
        {
          inherit mode;
          position = _: {
            props = position;
          };
        }
        (lib.optionalAttrs focus {
          focus-at-startup = {};
        })
      ]);

    mkStartupAppWorkspaces = lib.mapAttrsToList (
      workspace: matchers: {
        matches = matchers |> map (matcher: matcher // {at-startup = true;});
        open-on-workspace = workspace;
        open-focused = false;
      }
    );

    mkBindsWithProps = props:
      builtins.mapAttrs (
        _: content: (
          _: {inherit props content;}
        )
      );

    genBinds = range: bind: range |> map bind |> lib.mergeAttrsList;

    mkBindsWithMod = mod:
      lib.mapAttrs' (
        bind: action:
          lib.nameValuePair (lib.concatStrings [mod "+" bind]) action
      );
  in {
    packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      settings = with inputs.nix-colors.colorSchemes.onedark.palette; {
        prefer-no-csd = {};
        hotkey-overlay.skip-at-startup = {};
        screenshot-path = "~/Pictures/Screenshots/%d-%m-%Y-%H%M%S.png";
        xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;
        gestures.hot-corners.off = {};

        spawn-sh-at-startup = [
          "${lib.getExe pkgs.swaybg} -i $WALLPAPER -m fill"
        ];

        spawn-at-startup = with pkgs; [
          (lib.getExe pkgs'.element-desktop)
          (lib.getExe pkgs'.kitty)
          (lib.getExe pkgs'.librewolf)
          (lib.getExe pkgs'.mako)
          (lib.getExe pkgs'.swayidle)
          (lib.getExe pkgs'.waybar)
          (lib.getExe sunsetr)
          [(lib.getExe pkgs.wl-clip-persist) "--clipboard" "regular"]
        ];

        window-rules = builtins.concatLists [
          [
            {
              geometry-corner-radius = 10;
              clip-to-geometry = true;
              draw-border-with-background = false;
            }
            {
              matches = [
                {app-id = "librewolf";}
                {app-id = "gimp";}
                {title = "Element";}
              ];
              open-maximized = true;
            }
            {
              matches = [
                {app-id = "udiskie";}
              ];
              open-floating = true;
            }
            {
              matches = [
                {app-id = "at.yrlf.wl_mirror";}
              ];
              open-fullscreen = true;
            }
          ]
          (mkStartupAppWorkspaces {
            "1" = [
              {app-id = "kitty";}
            ];
            "2" = [
              {app-id = "librewolf";}
            ];
            "3" = [
              {title = "Element";}
            ];
          })
        ];

        layer-rules = [
          {
            matches = [
              {namespace = "wallpaper";}
            ];
            place-within-backdrop = true;
          }
        ];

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

        input = {
          disable-power-key-handling = {};

          focus-follows-mouse = _: {
            props.max-scroll-amount = "25%";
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

        outputs = mkMonitors {
          ${externalScreen} = {
            position = {
              x = -1280;
              y = 0;
            };
            mode = "1920x1080@144";
            focus = true;
          };
        };

        workspaces = mkWorkspaces {
          "1" = externalScreen;
          "2" = externalScreen;
          "3" = externalScreen;
        };

        animations.off = {};

        binds = let
          terminal = lib.getExe pkgs'.kitty;
        in
          lib.mergeAttrsList [
            (mkBindsWithProps {allow-when-locked = true;} {
              "XF86AudioRaiseVolume".spawn = [
                (lib.getExe pkgs'.change-volume)
                "5"
              ];
              "XF86AudioLowerVolume".spawn = [
                (lib.getExe pkgs'.change-volume)
                "-5"
              ];
              "XF86AudioMute".spawn = lib.getExe pkgs'.toggle-mute;
              "XF86AudioMicMute".spawn = lib.getExe pkgs'.toggle-mic-mute;
              "XF86AudioPlay".spawn = lib.getExe pkgs'.play-pause-track;
              "XF86AudioStop".spawn = lib.getExe pkgs'.stop-track;
              "XF86AudioPrev".spawn = lib.getExe pkgs'.previous-track;
              "XF86AudioNext".spawn = lib.getExe pkgs'.next-track;
              "XF86MonBrightnessUp".spawn = [
                (lib.getExe pkgs'.change-brightness)
                "10"
              ];
              "XF86MonBrightnessDown".spawn = [
                (lib.getExe pkgs'.change-brightness)
                "-10"
              ];
            })
            (genBinds (lib.range 1 9) (i: {
              "Mod+${toString i}".focus-workspace = i;
              "Mod+Shift+${toString i}".move-column-to-workspace = i;
            }))
            (mkBindsWithMod "Mod" {
              "H".focus-column-left = {};
              "J".focus-window-or-workspace-down = {};
              "K".focus-window-or-workspace-up = {};
              "L".focus-column-right = {};
            })
            (mkBindsWithMod "Mod+Shift" {
              "H".move-column-left = {};
              "J".move-window-down-or-to-workspace-down = {};
              "K".move-window-up-or-to-workspace-up = {};
              "L".move-column-right = {};

              "N".move-workspace-down = {};
              "P".move-workspace-up = {};
            })
            (mkBindsWithMod "Mod+Alt" {
              "H".focus-monitor-left = {};
              "J".focus-monitor-down = {};
              "K".focus-monitor-up = {};
              "L".focus-monitor-right = {};

              "M".spawn = lib.getExe pkgs'.mirror-output;
            })
            (mkBindsWithMod "Mod+Alt+Shift" {
              "H".move-column-to-monitor-left = {};
              "J".move-column-to-monitor-down = {};
              "K".move-column-to-monitor-up = {};
              "L".move-column-to-monitor-right = {};
            })
            (mkBindsWithMod "Mod+Ctrl" {
              "E".quit = _: {props.skip-confirmation = true;};
              "H".spawn = ["systemctl" "sleep"];
              "L".spawn = lib.getExe pkgs'.lock-screen;
              "R".spawn = ["systemctl" "reboot"];
              "S".spawn = ["systemctl" "poweroff"];
            })
            (mkBindsWithMod "Mod" {
              "WheelScrollDown".focus-column-right = {};
              "WheelScrollUp".focus-column-left = {};

              "Print".screenshot = _: {props.show-pointer = false;};

              "Escape".spawn = [
                (lib.getExe' pkgs'.mako "makoctl")
                "dismiss"
                "-a"
              ];

              "Comma".consume-or-expel-window-left = {};
              "Period".consume-or-expel-window-right = {};

              "Space".spawn = lib.getExe pkgs'.fuzzel;
              "Return".spawn = lib.getExe pkgs'.focus-window;

              "A".spawn = [terminal "-e" (lib.getExe pkgs'.wiremix)];
              "B".spawn = [terminal "-e" (lib.getExe pkgs.bluetui)];
              "C".spawn = [terminal "-e" (lib.getExe pkgs'.libqalculate)];
              "D".spawn = [terminal "-e" (lib.getExe pkgs.dua) "i"];
              "E".spawn = [terminal "-e" (lib.getExe pkgs'.yazi)];
              "F".fullscreen-window = {};
              "G".toggle-column-tabbed-display = {};
              "I".spawn = lib.getExe pkgs'.pick-color;
              "M".maximize-column = {};
              "N".spawn = [terminal "-e" (lib.getExe pkgs.impala)];
              "O".toggle-overview = {};
              "P".spawn = [terminal "-e" (lib.getExe pkgs.bottom) "-e"];
              "Q".close-window = {};
              "R".switch-preset-column-width = {};
              "S".spawn = [terminal "--hold" "-e" (lib.getExe pkgs'.fastfetch)];
              "T".spawn = terminal;
              "U".toggle-window-floating = {};
              "V".switch-focus-between-floating-and-tiling = {};
              "W".spawn = lib.getExe pkgs'.librewolf;
              "X".spawn = lib.getExe pkgs'.force-kill;
              "Y".center-column = {};
              "Z".spawn = [terminal "-e" (lib.getExe pkgs.calcure)];
            })
            {
              "Print" = _: {
                props.repeat = false;
                content.screenshot-screen = _: {props.show-pointer = false;};
              };
            }
          ];
      };
    };
  };
}
