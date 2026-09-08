{self, ...}: {
  flake.homeModules.niri = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.niri.binds = {
      appLauncher = lib.mkOption {};
      audioMixer = lib.mkOption {};
      bluetoothManager = lib.mkOption {};
      calculator = lib.mkOption {};
      diskUsageAnalyzer = lib.mkOption {};
      dismissNotifications = lib.mkOption {};
      fileExplorer = lib.mkOption {};
      lockScreen = lib.mkOption {};
      networkManager = lib.mkOption {};
      processManager = lib.mkOption {};
      systemInfo = lib.mkOption {};
      terminal = lib.mkOption {};
      webBrowser = lib.mkOption {};
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.niri.binds;

      mkBindsWithProps = _props:
        builtins.mapAttrs (
          _: content: content // {inherit _props;}
        );

      genBinds = range: bind: range |> map bind |> lib.mergeAttrsList;

      mkBindsWithMod = mod:
        lib.mapAttrs' (
          bind: action:
            lib.nameValuePair (lib.concatStrings [mod "+" bind]) action
        );
    in {
      wayland.windowManager.niri = {
        settings = {
          binds = lib.mergeAttrsList [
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
              "E".quit = {_props.skip-confirmation = true;};
              "H".spawn = ["systemctl" "sleep"];
              "L".spawn-sh = cfg.lockScreen;
              "R".spawn = ["systemctl" "reboot"];
              "S".spawn = ["systemctl" "poweroff"];
            })
            (mkBindsWithMod "Mod" {
              "WheelScrollDown".focus-column-right = {};
              "WheelScrollUp".focus-column-left = {};

              "Print".screenshot = {_props.show-pointer = false;};

              "Escape".spawn-sh = cfg.dismissNotifications;
              "Comma".consume-or-expel-window-left = {};
              "Period".consume-or-expel-window-right = {};

              "Space".spawn-sh = cfg.appLauncher;
              "Return".spawn = lib.getExe pkgs'.focus-window;

              "A".spawn-sh = cfg.audioMixer;
              "B".spawn-sh = cfg.bluetoothManager;
              "C".spawn-sh = cfg.calculator;
              "D".spawn-sh = cfg.diskUsageAnalyzer;
              "E".spawn-sh = cfg.fileExplorer;
              "F".fullscreen-window = {};
              "G".toggle-column-tabbed-display = {};
              "I".spawn = lib.getExe pkgs'.pick-color;
              "M".maximize-column = {};
              "N".spawn-sh = cfg.networkManager;
              "O".toggle-overview = {};
              "P".spawn-sh = cfg.processManager;
              "Q".close-window = {};
              "R".switch-preset-column-width = {};
              "S".spawn-sh = cfg.systemInfo;
              "T".spawn-sh = cfg.terminal;
              "U".toggle-window-floating = {};
              "V".switch-focus-between-floating-and-tiling = {};
              "W".spawn-sh = cfg.webBrowser;
              "X".spawn = lib.getExe pkgs'.force-kill;
              "Y".center-column = {};
            })
            {
              "Print" = {
                _props.repeat = false;
                screenshot-screen = {_props.show-pointer = false;};
              };
            }
          ];
        };
      };
    };
  };
}
