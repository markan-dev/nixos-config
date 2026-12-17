{self, ...}: {
  flake.homeModules.maro-user = {
    lib,
    pkgs,
    config,
    ...
  }: {
    imports = [
      self.homeModules.desktop-apps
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
      self.homeModules.libreoffice
      self.homeModules.librewolf
      self.homeModules.mako
      self.homeModules.mitos
      self.homeModules.nautilus
      self.homeModules.nh
      self.homeModules.niri
      self.homeModules.nix-your-shell
      self.homeModules.nushell
      self.homeModules.qalculate
      self.homeModules.sunsetr
      self.homeModules.swaybg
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
      audioPlayer = "${terminal} -e mpv --no-video";
      bluetoothManager = "${terminal} -e bluetui";
      brightnessDown = "swayosd-client --brightness -10";
      brightnessUp = "swayosd-client --brightness +10";
      documentViewer = "zathura";
      editor = "${terminal} -e hx";
      fileExplorer = "${terminal} -e yazi";
      imageViewer = "feh -d -.";
      lockSession = "hyprlock";
      networkManager = "${terminal} -e impala";
      terminal = "ghostty";
      terminalEditor = "hx";
      videoPlayer = "mpv";
      volumeDown = "swayosd-client --output-volume -5";
      volumeUp = "swayosd-client --output-volume +5";
      webBrowser = "librewolf";
    in {
      stylix.targets.river.enable = false;

      services = {
        gnome-keyring.enable = true;
        polkit-gnome.enable = true;
        ssh-agent.enable = true;
      };

      programs = {
        bottom.enable = true;
        carapace.enable = true;
        feh.enable = true;
        fzf.enable = true;
        impala.enable = true;
        mpv.enable = true;
        wiremix.enable = true;
        zathura.enable = true;
        zoxide.enable = true;
      };

      home.packages = with pkgs; [
        bluetui
        dua
        inkscape
        pkgs'.convert-all
        pkgs'.create-zip
        pkgs'.new-dev-shell
        pkgs'.niri-utils
        webcord
      ];

      prefs = {
        user = {
          username = "maro";
          dirs = ["Work" "Shortcuts"];
        };

        helix.language-servers = {
          hostNames = ["legion" "thinkpad"];
          inherit flakeDir;
        };

        mitos.language-servers = {
          hostNames = ["legion" "thinkpad"];
          inherit flakeDir;
        };

        lazygit = {
          inherit terminalEditor;
        };

        fuzzel = {
          openInTerminal = "${terminal} -e";
        };

        nushell = {
          inherit terminalEditor;
        };

        nh = {
          inherit flakeDir;
        };

        librewolf = {
          profile.debug = false;
        };

        desktopApps = {
          default = {
            inherit
              audioPlayer
              documentViewer
              editor
              fileExplorer
              imageViewer
              videoPlayer
              webBrowser
              ;
          };
          hidden = [
            "cups"
            "kvantum"
            "kvantummanager"
            "nixos"
            "nixos-manual"
            "qt5"
            "qt5ct"
            "qt6"
            "qt6ct"
          ];
        };

        yazi = {
          filechooser = {
            openInTerminal = "${terminal} --title='terminal-filechooser' -e";
          };
          opener = {
            defaultOpener = "xdg-open";
            createZip = "${terminal} -e create-zip";
            gitViewer = "${terminal} -e lazygit -p";
            reveal = lib.getExe pkgs'.reveal;
            inherit
              audioPlayer
              documentViewer
              editor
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

        niri = {
          xkb = {
            layout = "pl";
            options = "caps:escape";
          };

          inherit lockSession;

          binds = {
            appLauncher = "fuzzel";
            calculator = "${terminal} -e qalc";
            diskUsageAnalyzer = "${terminal} -e dua i";
            dismissNotifications = "makoctl dismiss -a";
            nextTrack = "swayosd-client --playerctl next";
            playPauseTrack = "swayosd-client --playerctl play-pause";
            previousTrack = "swayosd-client --playerctl previous";
            systemMonitor = "${terminal} -e btm -e";
            stopTrack = "swayosd-client --playerctl stop";
            systemInfo = "${terminal} --wait-after-command -e fastfetch";
            toggleMute = "swayosd-client --output-volume mute-toggle";
            inherit
              audioMixer
              bluetoothManager
              brightnessDown
              brightnessUp
              fileExplorer
              lockSession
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
                {app-id = "com.obsproject.Studio";}
                {app-id = "element";}
                {app-id = "gimp";}
                {app-id = "libreoffice";}
                {app-id = "librewolf";}
                {app-id = "org.gnome.Boxes";}
                {app-id = "org.kde.kdenlive";}
                {app-id = "org.ladybird.Ladybird";}
                {app-id = "webcord";}
              ];
              rules.open-maximized = true;
            }
            {
              matches = [
                {app-id = "feh";}
              ];
              rules.open-fullscreen = false;
            }
            {
              matches = [
                {app-id = "libreoffice";}
              ];
              rules = {
                open-maximized-to-edges = false;
              };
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
                  app-id = "element";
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
