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
      self.homeModules.swaybg
      self.homeModules.swayidle
      self.homeModules.swayosd
      self.homeModules.udiskie
      self.homeModules.user
      self.homeModules.waybar
      self.homeModules.wl-clipboard
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      externalMonitor = "Samsung Electric Company LS27AG30x H4PWB00182";
      flakeDir = "${config.home.homeDirectory}/nixos-config";

      audioMixer = "${terminal} -e wiremix -v output";
      audioPlayer = "decibels";
      bluetoothManager = "${terminal} -e bluetui";
      brightnessDown = "swayosd-client --brightness -10";
      brightnessUp = "swayosd-client --brightness +10";
      documentViewer = "papers";
      editor = "${terminal} -e hx";
      fileExplorer = "${terminal} -e yazi";
      imageEditor = "gimp";
      imageViewer = "loupe";
      lockScreen = "hyprlock";
      networkManager = "${terminal} -e impala";
      terminal = "ghostty";
      terminalEditor = "hx";
      videoPlayer = "showtime";
      volumeDown = "swayosd-client --output-volume -5";
      volumeUp = "swayosd-client --output-volume +5";
      webBrowser = "librewolf";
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
        pkgs'.libqalculate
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

        fuzzel = {
          terminal = "${terminal} -e";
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
          gitViewer = "${terminal} -e lazygit -p";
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
            terminal = "${terminal} --title='terminal-filechooser' -e";
          };
          opener = {
            createZip = "${terminal} -e create-zip";
            defaultOpener = "xdg-open";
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
          powerOffMonitors = "niri msg power-off-monitors";
          powerOnMonitors = "niri msg power-on-monitors";
          inherit lockScreen;
        };

        niri = {
          xkb = {
            layout = "pl";
            options = "caps:escape";
          };

          binds = {
            appLauncher = lib.getExe pkgs.fuzzel;
            calculator = "qalc";
            diskUsageAnalyzer = "dua i";
            dismissNotifications = "makoctl dismiss -a";
            nextTrack = "swayosd-client --playerctl next";
            playPauseTrack = "swayosd-client --playerctl play-pause";
            previousTrack = "swayosd-client --playerctl previous";
            systemMonitor = "${terminal} -e bottom -e";
            stopTrack = "swayosd-client --playerctl stop";
            systemInfo = "${terminal} --wait-after-command -e fastfetch";
            toggleMute = "swayosd-client --output-volume mute-toggle";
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
            "element-desktop"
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
                  app-id = "${terminal}";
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
                {namespace = "wallpaper";}
              ];
              rules.place-within-backdrop = true;
            }
            {
              matches = [
                {namespace = "waybar";}
                {namespace = "launcher";}
              ];
              rules = {
                shadow.on = {};
                geometry-corner-radius = 10;
              };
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
