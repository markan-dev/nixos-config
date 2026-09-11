{self, ...}: {
  flake.homeModules.maro-user = {
    lib,
    pkgs,
    config,
    ...
  }: {
    imports = [
      self.homeModules.default-apps
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.fastfetch
      self.homeModules.fuzzel
      self.homeModules.ghostty
      self.homeModules.gimp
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
      self.homeModules.swayosd
      self.homeModules.udiskie
      self.homeModules.user
      self.homeModules.waybar
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      termExec = opts: cmd:
        [[terminal] opts ["-e"] cmd]
        |> lib.concatLists
        |> lib.concatStringsSep " ";
      osd = lib.getExe' pkgs.swayosd "swayosd-client";

      externalMonitor = "Samsung Electric Company LS27AG30x H4PWB00182";
      flakeDir = "${config.home.homeDirectory}/nixos-config";
      wallpaper = ./wallpaper.png;

      audioMixer = termExec ["--title=audio-mixer"] [
        (lib.getExe pkgs.wiremix)
        "-v"
        "output"
      ];
      audioPlayer = lib.getExe pkgs.decibels;
      bluetoothManager = termExec ["--title=bluetooth-manager"] [
        (lib.getExe pkgs.bluetui)
      ];
      brightnessDown = "${osd} --brightness -10";
      brightnessUp = "${osd} --brightness +10";
      documentViewer = lib.getExe pkgs.papers;
      editor = termExec ["--title=editor"] [
        terminalEditor
      ];
      fileExplorer = termExec ["--title=file-explorer"] [
        (lib.getExe pkgs.yazi)
      ];
      imageEditor = lib.getExe pkgs.gimp;
      imageViewer = lib.getExe pkgs.loupe;
      lockScreen = lib.getExe pkgs.hyprlock;
      networkManager = termExec ["--title=network-manager"] [
        (lib.getExe pkgs.impala)
      ];
      terminal = lib.getExe pkgs.ghostty;
      terminalEditor = lib.getExe pkgs.helix;
      videoPlayer = lib.getExe pkgs.showtime;
      volumeDown = "${osd} --output-volume -5";
      volumeUp = "${osd} --output-volume +5";
      webBrowser = lib.getExe config.programs.librewolf.finalPackage;
    in {
      services = {
        gnome-keyring.enable = true;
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
        gnome-disk-utility
        impala
        libreoffice-stable
        loupe
        nh
        papers
        pkgs'.create-zip
        pkgs'.new-dev-shell
        showtime
        simple-scan
        wiremix
      ];

      prefs = {
        user = {
          username = "maro";
          dirs = ["Work" "Shortcuts" ".secrets"];
        };

        helix.language-servers = {
          hostNames = ["legion" "thinkpad"];
          inherit flakeDir;
        };

        lazygit = {
          inherit terminalEditor;
        };

        librewolf = {
          profile.devTools = false;
        };

        shell = {
          inherit
            flakeDir
            terminal
            terminalEditor
            ;
        };

        defaultApps = {
          gitViewer = termExec ["--title=git-viewer"] [
            (lib.getExe pkgs.lazygit)
            "-p"
          ];
          inherit
            audioPlayer
            documentViewer
            editor
            fileExplorer
            imageEditor
            imageViewer
            videoPlayer
            webBrowser
            ;
        };

        yazi = {
          filechooser = {
            terminal = termExec ["--title='terminal-filechooser'"] [];
          };
          opener = {
            createZip = termExec ["--title=create-zip"] [
              (lib.getExe pkgs'.create-zip)
            ];
            defaultOpener = lib.getExe pkgs'.xdg-open;
            reveal = lib.getExe pkgs'.reveal;
            inherit
              audioPlayer
              documentViewer
              editor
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
            audioMixer
            bluetoothManager
            brightnessDown
            brightnessUp
            networkManager
            volumeDown
            volumeUp
            ;
        };

        swayidle = {
          powerOffMonitors = "${lib.getExe pkgs.niri} msg power-off-monitors";
          powerOnMonitors = "${lib.getExe pkgs.niri} msg power-on-monitors";
          inherit lockScreen;
        };

        niri = {
          inherit wallpaper;

          xkb = {
            layout = "pl";
            options = "caps:escape";
          };

          binds = {
            appLauncher = lib.getExe pkgs.fuzzel;
            calculator = termExec ["--title=calculator"] [
              (lib.getExe pkgs'.libqalculate)
            ];
            diskUsageAnalyzer = termExec ["--title=disk-usage-analyzer"] [
              (lib.getExe pkgs.dua)
              "i"
            ];
            dismissNotifications = "${lib.getExe' pkgs.mako "makoctl"} dismiss -a";
            nextTrack = "${osd} --playerctl next";
            playPauseTrack = "${osd} --playerctl play-pause";
            previousTrack = "${osd} --playerctl previous";
            systemMonitor = termExec ["--title=system-monitor"] [
              (lib.getExe pkgs.bottom)
              "-e"
            ];
            stopTrack = "${osd} --playerctl stop";
            systemInfo =
              termExec ["--wait-after-command" "--title=system-info"]
              [(lib.getExe pkgs.fastfetch)];
            toggleMute = "${osd} --output-volume mute-toggle";
            inherit
              audioMixer
              bluetoothManager
              brightnessDown
              brightnessUp
              fileExplorer
              lockScreen
              networkManager
              terminal
              volumeDown
              volumeUp
              webBrowser
              ;
          };

          startup = [
            (lib.getExe pkgs'.element-desktop)
            (lib.getExe pkgs.sunsetr)
            (lib.getExe pkgs.waybar)
            terminal
            webBrowser
          ];

          workspaces = [
            {
              name = "terminal";
              output = externalMonitor;
            }
            {
              name = "browser";
              output = externalMonitor;
            }
            {
              name = "matrix";
              output = externalMonitor;
            }
          ];

          window-rules = [
            {
              matches = [
                {app-id = "Spotify";}
                {app-id = "gimp";}
                {app-id = "librewolf";}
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
                {
                  app-id = "ghostty";
                  at-startup = true;
                }
              ];
              rules = {
                open-on-workspace = "terminal";
                open-focused = false;
              };
            }
            {
              matches = [
                {
                  app-id = "librewolf";
                  at-startup = true;
                }
              ];
              rules = {
                open-on-workspace = "browser";
                open-focused = false;
              };
            }
            {
              matches = [
                {
                  title = "Element";
                  at-startup = true;
                }
              ];
              rules = {
                open-on-workspace = "matrix";
                open-focused = false;
              };
            }
          ];

          layer-rules = [
            {
              matches = [
                {namespace = "waybar";}
              ];
              rules.shadow.on = {};
            }
          ];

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
