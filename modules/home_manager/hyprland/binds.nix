{
  lib,
  config,
  ...
}:
let
  cfg = config.custom.hyprland.binds;
  cmd = config.custom.global.cmd;
  directionKeys =
    if cfg.vimMode then
      {
        down = "J";
        left = "H";
        right = "L";
        up = "K";
      }
    else
      {
        down = "down";
        left = "left";
        right = "right";
        up = "up";
      };
in
{
  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland.settings =
      let
        withMod = mod: binds: map (bind: "${mod}, ${bind}") binds;
      in
      {
        bindl = withMod "" [
          "XF86AudioMicMute, exec, ${cmd.toggleMicMute}"
          "XF86AudioMute, exec, ${cmd.toggleMute}"
          "XF86AudioNext, exec, ${cmd.nextTrack}"
          "XF86AudioPause, exec, ${cmd.playPauseTrack}"
          "XF86AudioPlay, exec, ${cmd.playPauseTrack}"
          "XF86AudioPrev, exec, ${cmd.previousTrack}"
          "XF86AudioStop, exec, ${cmd.stopTrack}"
        ];

        bindm = withMod "${cfg.mainMod}" [
          "mouse:272, movewindow"
          "mouse:273, resizewindow"
        ];

        bindel = withMod "" [
          "XF86AudioLowerVolume, exec, ${cmd.decreaseVolume}"
          "XF86AudioRaiseVolume, exec, ${cmd.increaseVolume}"
          "XF86MonBrightnessDown, exec, ${cmd.decreaseBrightness}"
          "XF86MonBrightnessUp, exec, ${cmd.increaseBrightness}"
        ];

        binde =
          let
            mkZoomCmd =
              op:
              "hyprctl keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor | awk '/^float.*/ {print $2 ${op} ${toString cfg.zoomStep}}')";
          in
          withMod cfg.mainMod [
            "equal, exec, ${mkZoomCmd "+"}"
            "minus, exec, ${mkZoomCmd "-"}"
          ];

        bind =
          let
            resizeWindowStep = toString cfg.resizeWindowStep;

            mkWorkspaceBind =
              id:
              builtins.concatLists [
                (withMod "${cfg.mainMod}" [
                  "${id}, workspace, ${id}"
                ])
                (withMod "${cfg.mainMod} SHIFT" [
                  "${id}, movetoworkspace, ${id}"
                ])
              ];

            mkWorkspaceBinds =
              workspaceIds: workspaceIds |> map toString |> map mkWorkspaceBind |> builtins.concatLists;

            mkDirectionalBind =
              direction: key:
              let
                option = builtins.substring 0 1 direction;
              in
              builtins.concatLists [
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
              ];

            mkDirectionalBinds =
              directions: directions |> lib.mapAttrsToList mkDirectionalBind |> builtins.concatLists;
          in
          builtins.concatLists [
            (mkWorkspaceBinds (lib.range 1 9))
            (mkDirectionalBinds directionKeys)
            (withMod "" [
              "PRINT, exec, ${cmd.takeScreenshot}"
              "XF86Calculator, exec, ${cmd.calculator}"
            ])
            (withMod "ALT" [
              "TAB, cyclenext"
              "TAB, alterzorder, top"
            ])
            (withMod "ALT SHIFT" [
              "TAB, cyclenext, prev"
              "TAB, alterzorder, top"
            ])
            (withMod "${cfg.mainMod} CTRL SHIFT" [
              "${directionKeys.right}, resizeactive, ${resizeWindowStep} 0"
              "${directionKeys.left}, resizeactive, -${resizeWindowStep} 0"
              "${directionKeys.up}, resizeactive, 0 -${resizeWindowStep}"
              "${directionKeys.down}, resizeactive, 0 ${resizeWindowStep}"
            ])
            (withMod "${cfg.mainMod} ALT" [
              "G, togglegroup"
              "L, lockactivegroup"
              "TAB, changegroupactive"
            ])
            (withMod "${cfg.mainMod} ALT SHIFT" [
              "TAB, changegroupactive, b"
            ])
            (withMod "${cfg.mainMod} CTRL" [
              "E, exec, loginctl terminate-user ${config.home.username}"
              "S, exec, systemctl poweroff"
              "R, exec, systemctl reboot"
              "H, exec, systemctl sleep"
              "L, exec, ${cmd.lockScreen}"
            ])
            (withMod "${cfg.mainMod} SHIFT" [
              "Q, exec, ${cmd.killActive}"
              "TAB, workspace, e-1"
            ])
            (withMod cfg.mainMod [
              "0, exec, hyprctl keyword cursor:zoom_factor 1"
              "PRINT, exec, ${cmd.screenshotMenu}"
              "SPACE, exec, ${cmd.appLauncher}"
              "TAB, workspace, e+1"
              "A, exec, ${cmd.audioController}"
              "B, exec, ${cmd.bluetoothCli}"
              "C, exec, ${cmd.calculator}"
              "D, exec, ${cmd.diskUsageAnalyzer}"
              "E, exec, ${cmd.editor}"
              "F, fullscreen"
              "G, exec, ${cmd.toggleGameMode}"
              "I, exec, ${cmd.systemInfo}"
              "M, exec, ${cmd.systemMonitor}"
              "N, exec, ${cmd.networkManager}"
              "O, exec, ${cmd.fileExplorer}"
              "P, exec, ${cmd.colorPicker}"
              "Q, killactive"
              "R, exec, ${cmd.reload}"
              "S, swapsplit"
              "T, exec, ${cmd.terminal}"
              "U, togglefloating"
              "W, exec, ${cmd.webBrowser}"
              "X, exec, ${cmd.matrixCli}"
              "Y, togglesplit"
              "Z, exec, ${cmd.toggleNightLight}"
            ])
          ];
      };
  };
}
