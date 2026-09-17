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
      brightnessDown = lib.mkOption {};
      brightnessUp = lib.mkOption {};
      calculator = lib.mkOption {};
      diskUsageAnalyzer = lib.mkOption {};
      dismissNotifications = lib.mkOption {};
      fileExplorer = lib.mkOption {};
      lockSession = lib.mkOption {};
      networkManager = lib.mkOption {};
      nextTrack = lib.mkOption {};
      playPauseTrack = lib.mkOption {};
      previousTrack = lib.mkOption {};
      systemMonitor = lib.mkOption {};
      stopTrack = lib.mkOption {};
      systemInfo = lib.mkOption {};
      terminal = lib.mkOption {};
      toggleMute = lib.mkOption {};
      volumeDown = lib.mkOption {};
      volumeUp = lib.mkOption {};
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
            lib.nameValuePair "${mod}+${bind}" action
        );
    in {
      wayland.windowManager.niri = {
        settings = {
          binds = lib.mergeAttrsList [
            (mkBindsWithProps {allow-when-locked = true;} {
              "XF86AudioRaiseVolume".spawn-sh = cfg.volumeUp;
              "XF86AudioLowerVolume".spawn-sh = cfg.volumeDown;
              "XF86AudioMute".spawn-sh = cfg.toggleMute;
              "XF86AudioPlay".spawn-sh = cfg.playPauseTrack;
              "XF86AudioStop".spawn-sh = cfg.stopTrack;
              "XF86AudioPrev".spawn-sh = cfg.previousTrack;
              "XF86AudioNext".spawn-sh = cfg.nextTrack;
              "XF86MonBrightnessUp".spawn-sh = cfg.brightnessUp;
              "XF86MonBrightnessDown".spawn-sh = cfg.brightnessDown;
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

              "M".spawn = [(lib.getExe pkgs'.niri-utils) "mirror-output"];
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
              "L".spawn-sh = cfg.lockSession;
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
              "Return".spawn = [(lib.getExe pkgs'.niri-utils) "focus-window"];

              "A".spawn-sh = cfg.audioMixer;
              "B".spawn-sh = cfg.bluetoothManager;
              "C".spawn-sh = cfg.calculator;
              "D".spawn-sh = cfg.diskUsageAnalyzer;
              "E".spawn-sh = cfg.fileExplorer;
              "F".fullscreen-window = {};
              "G".toggle-column-tabbed-display = {};
              "I".spawn = [(lib.getExe pkgs'.niri-utils) "pick-color"];
              "M".maximize-column = {};
              "N".spawn-sh = cfg.networkManager;
              "O".toggle-overview = {};
              "P".spawn-sh = cfg.systemMonitor;
              "Q".close-window = {};
              "R".switch-preset-column-width = {};
              "S".spawn-sh = cfg.systemInfo;
              "T".spawn-sh = cfg.terminal;
              "U".toggle-window-floating = {};
              "V".switch-focus-between-floating-and-tiling = {};
              "W".spawn-sh = cfg.webBrowser;
              "X".spawn = [(lib.getExe pkgs'.niri-utils) "force-kill"];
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
