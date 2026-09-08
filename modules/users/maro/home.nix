{
  self,
  inputs,
  ...
}: {
  flake.homeModules.maroUser = {
    lib,
    pkgs,
    config,
    ...
  }: {
    imports = [
      inputs.nix-colors.homeManagerModules.default
      self.homeModules.default-apps
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.fastfetch
      self.homeModules.fuzzel
      self.homeModules.ghostty
      self.homeModules.git
      self.homeModules.helix
      self.homeModules.hyprlock
      self.homeModules.keepassxc
      self.homeModules.lazygit
      self.homeModules.librewolf
      self.homeModules.mako
      self.homeModules.niri
      self.homeModules.shell
      self.homeModules.sunsetr
      self.homeModules.swayidle
      self.homeModules.theme
      self.homeModules.udiskie
      self.homeModules.user
      self.homeModules.waybar
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      flakeDir = "${config.home.homeDirectory}/nixos-config";
      wallpaper = ./wallpaper.png;
      externalMonitor = "Samsung Electric Company LS27AG30x H4PWB00182";

      terminal = lib.getExe pkgs.ghostty;
      openInTerminal = cmd: lib.concatStringsSep " " [terminal "-e" cmd];

      powerOnMonitors = "${lib.getExe pkgs.niri} msg power-on-monitors";
      powerOffMonitors = "${lib.getExe pkgs.niri} msg power-off-monitors";
      appLauncher = lib.getExe pkgs.fuzzel;
      audioMixer = openInTerminal "${lib.getExe pkgs.wiremix} -t output";
      audioPlayer = lib.getExe pkgs.decibels;
      bar = lib.getExe pkgs.waybar;
      blueLightFilter = lib.getExe pkgs.sunsetr;
      bluetoothManager = openInTerminal (lib.getExe pkgs.bluetui);
      calculator = openInTerminal (lib.getExe pkgs'.libqalculate);
      diskUsageAnalyzer = openInTerminal "${lib.getExe pkgs.dua} i";
      dismissNotifications = "${lib.getExe' pkgs.mako "makoctl"} dismiss -a";
      documentViewer = lib.getExe pkgs.papers;
      editor = openInTerminal terminalEditor;
      fileExplorer = openInTerminal (lib.getExe pkgs.yazi);
      gitCli = openInTerminal "${lib.getExe pkgs'.lazygit} -p";
      imageEditor = lib.getExe pkgs.gimp;
      imageViewer = lib.getExe pkgs.loupe;
      lockScreen = lib.getExe pkgs.hyprlock;
      matrixCli = lib.getExe pkgs'.element-desktop;
      networkManager = openInTerminal (lib.getExe pkgs.impala);
      processManager = openInTerminal "${lib.getExe pkgs.bottom} -e";
      systemInfo = openInTerminal "--wait-after-command ${lib.getExe pkgs.fastfetch}";
      terminalEditor = lib.getExe pkgs'.helix;
      videoPlayer = lib.getExe pkgs.showtime;
      webBrowser = lib.getExe config.programs.librewolf.finalPackage;
    in {
      colorScheme = inputs.nix-colors.colorSchemes.onedark;

      services = {
        polkit-gnome.enable = true;
        ssh-agent.enable = true;
      };

      home.packages = with pkgs; [
        bluetui
        bottom
        decibels
        dua
        eartag
        ffmpeg
        gimp
        gnome-disk-utility
        impala
        libreoffice-stable
        loupe
        nh
        papers
        pkgs'.create-zip
        pkgs'.libqalculate
        pkgs'.new-dev-shell
        wiremix
        showtime
        simple-scan
      ];

      prefs = {
        user = {
          username = "maro";
          dirs = ["Work" "Shortcuts" ".secrets"];
        };

        shell = {
          inherit
            terminalEditor
            flakeDir
            ;
        };

        defaultApps = {
          inherit
            audioPlayer
            documentViewer
            editor
            fileExplorer
            gitCli
            imageEditor
            imageViewer
            terminal
            videoPlayer
            webBrowser
            ;
        };

        yazi = {
          opener = {
            inherit
              audioPlayer
              documentViewer
              editor
              gitCli
              imageEditor
              imageViewer
              terminal
              terminalEditor
              videoPlayer
              webBrowser
              ;
          };
        };

        waybar = {
          inherit
            networkManager
            bluetoothManager
            audioMixer
            ;
        };

        librewolf = {
          devTools = false;
        };

        lazygit = {
          inherit terminalEditor;
        };

        swayidle = {
          inherit
            lockScreen
            powerOffMonitors
            powerOnMonitors
            ;
        };

        hyprlock = {
          inherit wallpaper;
        };

        niri = {
          binds = {
            inherit
              appLauncher
              audioMixer
              bluetoothManager
              calculator
              diskUsageAnalyzer
              dismissNotifications
              fileExplorer
              lockScreen
              networkManager
              processManager
              systemInfo
              terminal
              webBrowser
              ;
          };

          startup = [
            "${lib.getExe pkgs.swaybg} -i ${wallpaper} -m fill"
            "${lib.getExe pkgs.wl-clip-persist} --clipboard regular"
            bar
            blueLightFilter
            matrixCli
            terminal
            webBrowser
          ];

          workspaces = {
            terminal = externalMonitor;
            browser = externalMonitor;
            matrix = externalMonitor;
          };

          window-rules = [
            {
              matches = [
                {app-id = "librewolf";}
                {app-id = "gimp";}
                {title = "Element";}
              ];
              rules.open-maximized = true;
            }
            {
              matches = [
                {app-id = "udiskie";}
              ];
              rules.open-floating = true;
            }
            {
              matches = [
                {app-id = "ghostty";}
                {at-startup = true;}
              ];
              rules = {
                open-on-workspace = "terminal";
                open-focused = false;
              };
            }
            {
              matches = [
                {app-id = "librewolf";}
                {at-startup = true;}
              ];
              rules = {
                open-on-workspace = "browser";
                open-focused = false;
              };
            }
            {
              matches = [
                {title = "Element";}
                {at-startup = true;}
              ];
              rules = {
                open-on-workspace = "matrix";
                open-focused = false;
              };
            }
          ];

          layer-rules = [];

          outputs = {
            ${externalMonitor} = {
              position = {
                x = -1280;
                y = 0;
              };
              focus = true;
              mode = "1920x1080@144";
            };
          };
        };
      };
    };
  };
}
