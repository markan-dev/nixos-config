{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.hyprland.binds;
  global = config.custom.global;
  directionKeys =
    if cfg.vimMode
    then {
      down = "J";
      left = "H";
      right = "L";
      up = "K";
    }
    else {
      down = "down";
      left = "left";
      right = "right";
      up = "up";
    };
in {
  config = with global.cmd;
    lib.mkIf cfg.enable {
      wayland.windowManager.hyprland.settings = let
        withMod = mod: binds: map (bind: "${mod}, ${bind}") binds;
      in {
        bindl = withMod "" [
          "XF86AudioMicMute, exec, ${toggleMicMute}"
          "XF86AudioMute, exec, ${toggleMute}"
          "XF86AudioNext, exec, ${nextTrack}"
          "XF86AudioPause, exec, ${playPauseTrack}"
          "XF86AudioPlay, exec, ${playPauseTrack}"
          "XF86AudioPrev, exec, ${previousTrack}"
          "XF86AudioStop, exec, ${stopTrack}"
        ];

        bindm = withMod "${cfg.mainMod}" [
          "mouse:272, movewindow"
          "mouse:273, resizewindow"
        ];

        bindel = withMod "" [
          "XF86AudioLowerVolume, exec, ${decreaseVolume}"
          "XF86AudioRaiseVolume, exec, ${increaseVolume}"
          "XF86MonBrightnessDown, exec, ${decreaseBrightness}"
          "XF86MonBrightnessUp, exec, ${increaseBrightness}"
        ];

        binde = let
          mkZoomCmd = op: "hyprctl keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor | awk '/^float.*/ {print $2 ${op} ${toString cfg.zoomStep}}')";
        in
          withMod cfg.mainMod [
            "equal, exec, ${mkZoomCmd "+"}"
            "minus, exec, ${mkZoomCmd "-"}"
          ];

        bind = with builtins; let
          resizeWindowStep = toString cfg.resizeWindowStep;

          mkWorkspaceBinds = workspaceIds: binds:
            workspaceIds
            |> map toString
            |> map binds
            |> map concatLists
            |> concatLists;

          mkDirectionalBinds = directions: binds:
            directions
            |> lib.mapAttrsToList (dir: key: binds key (substring 0 1 dir))
            |> map concatLists
            |> concatLists;
        in
          concatLists [
            (mkWorkspaceBinds (lib.range 1 9) (id: [
              (withMod "${cfg.mainMod}" [
                "${id}, workspace, ${id}"
              ])
              (withMod "${cfg.mainMod} SHIFT" [
                "${id}, movetoworkspace, ${id}"
              ])
            ]))
            (mkDirectionalBinds directionKeys (key: option: [
              (withMod "${cfg.mainMod}" [
                "${key}, movefocus, ${option}"
                "${key}, alterzorder, top"
              ])
              (withMod "${cfg.mainMod} SHIFT" [
                "${key}, movewindow, ${option}"
              ])
              (withMod "${cfg.mainMod} ALT" [
                "${key}, movewindoworgroup, ${option}"
              ])
            ]))
            (withMod "" [
              "PRINT, exec, ${takeScreenshot}"
              "XF86Calculator, exec, ${calculator}"
            ])
            (withMod "ALT" [
              "TAB, cyclenext"
              "TAB, alterzorder, top"
            ])
            (withMod "ALT SHIFT" [
              "TAB, cyclenext, prev"
              "TAB, alterzorder, top"
            ])
            (withMod "${cfg.mainMod} ALT" [
              "TAB, changegroupactive"
              "G, lockactivegroup, toggle"
            ])
            (withMod "${cfg.mainMod} ALT SHIFT" [
              "TAB, changegroupactive, b"
            ])
            (withMod "${cfg.mainMod} CTRL SHIFT" [
              "${directionKeys.down}, resizeactive, 0 ${resizeWindowStep}"
              "${directionKeys.left}, resizeactive, -${resizeWindowStep} 0"
              "${directionKeys.right}, resizeactive, ${resizeWindowStep} 0"
              "${directionKeys.up}, resizeactive, 0 -${resizeWindowStep}"
            ])
            (withMod "${cfg.mainMod} CTRL" [
              "E, exec, loginctl terminate-user ${config.home.username}"
              "H, exec, systemctl sleep"
              "L, exec, ${lockScreen}"
              "R, exec, systemctl reboot"
              "S, exec, systemctl poweroff"
            ])
            (withMod "${cfg.mainMod} SHIFT" [
              "Q, exec, ${killActive}"
              "TAB, workspace, e-1"
            ])
            (withMod cfg.mainMod [
              "0, exec, hyprctl keyword cursor:zoom_factor 1"
              "PRINT, exec, ${screenshotMenu}"
              "ESCAPE, exec, ${closeAllNotifications}"
              "SPACE, exec, ${appLauncher}"
              "TAB, workspace, e+1"
              "A, exec, ${audioController}"
              "B, exec, ${bluetoothCli}"
              "C, exec, ${calculator}"
              "D, exec, ${diskUsageAnalyzer}"
              "E, exec, ${editor}"
              "F, fullscreen"
              "G, togglegroup"
              "I, exec, ${systemInfo}"
              "M, exec, ${systemMonitor}"
              "N, exec, ${networkManager}"
              "O, exec, ${fileExplorer}"
              "P, exec, ${colorPicker}"
              "Q, killactive"
              "R, exec, ${reload}"
              "S, swapsplit"
              "T, exec, ${terminal}"
              "U, togglefloating"
              "W, exec, ${webBrowser}"
              "X, exec, ${matrixCli}"
              "Y, togglesplit"
              "Z, exec, ${toggleNightLight}"
            ])
          ];
      };
    };
}
