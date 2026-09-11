{
  self,
  inputs,
  ...
}: {
  flake.homeModules.maro-user = {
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
      self.homeModules.theme
      self.homeModules.udiskie
      self.homeModules.user
      self.homeModules.waybar
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      termExec' = opts: cmd:
        [[terminal] opts ["-e"] cmd]
        |> lib.concatLists
        |> lib.concatStringsSep " ";
      termExec = termExec' [];
      osd = lib.getExe' pkgs.swayosd "swayosd-client";

      externalMonitor = "Samsung Electric Company LS27AG30x H4PWB00182";
      flakeDir = "${config.home.homeDirectory}/nixos-config";
      fontFamily = "JetbrainsMono Nerd Font";
      wallpaper = ./wallpaper.png;

      audioMixer = termExec [(lib.getExe pkgs.wiremix) "-v" "output"];
      audioPlayer = lib.getExe pkgs.decibels;
      bluetoothManager = termExec [(lib.getExe pkgs.bluetui)];
      brightnessDown = "${osd} --brightness -10";
      brightnessUp = "${osd} --brightness +10";
      documentViewer = lib.getExe pkgs.papers;
      editor = termExec [terminalEditor];
      fileExplorer = termExec [(lib.getExe pkgs.yazi)];
      imageEditor = lib.getExe pkgs.gimp;
      imageViewer = lib.getExe pkgs.loupe;
      lockScreen = lib.getExe pkgs.hyprlock;
      networkManager = termExec [(lib.getExe pkgs.impala)];
      terminal = lib.getExe pkgs.ghostty;
      terminalEditor = lib.getExe pkgs.helix;
      videoPlayer = lib.getExe pkgs.showtime;
      volumeDown = "${osd} --output-volume -5";
      volumeUp = "${osd} --output-volume +5";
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

        element-desktop = {inherit fontFamily;};
        fuzzel = {inherit fontFamily;};
        ghostty = {inherit fontFamily;};
        lazygit = {inherit terminalEditor;};
        mako = {inherit fontFamily;};
        theme = {inherit fontFamily;};

        helix = {
          theme = "onedark";
          language-servers = {
            hostNames = ["legion" "thinkpad"];
            inherit flakeDir;
          };
        };

        shell = {
          inherit
            flakeDir
            terminal
            terminalEditor
            ;
        };

        defaultApps = {
          gitViewer = termExec [(lib.getExe pkgs.lazygit) "-p"];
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
            terminal = termExec' ["--title='terminal-filechooser'"] [];
          };
          opener = {
            createZip = termExec [(lib.getExe pkgs'.create-zip)];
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
            fontFamily
            networkManager
            volumeDown
            volumeUp
            ;
        };

        librewolf = {
        };

        swayidle = {
          powerOffMonitors = "${lib.getExe pkgs.niri} msg power-off-monitors";
          powerOnMonitors = "${lib.getExe pkgs.niri} msg power-on-monitors";
          inherit lockScreen;
        };

        hyprlock = {
          inherit
            fontFamily
            wallpaper
            ;
        };

        librewolf = {
          profile = {
            devTools = false;
            inherit fontFamily;
          };
          policies = {
            extensions = {
              "CanvasBlocker@kkapsner.de" = "canvasblocker";
              "keepassxc-browser@keepassxc.org" = "keepassxc-browser";
              "uBlock0@raymondhill.net" = "ublock-origin";
            };
            searchEngines = {
              default = "DuckDuckGo";
              engines = {
                "DuckDuckGo" = {
                  alias = "@ddg";
                  icon = "https://duckduckgo.com/favicon.ico";
                  params.q = "{searchTerms}";
                  template = "https://noai.duckduckgo.com/search";
                };
                "Lumo AI" = {
                  template = "https://lumo.proton.me/guest";
                  params.q = "{searchTerms}";
                  icon = "https://lumo.proton.me/assets/static/favicon.c3c7c9e00e0d5ffdc91f.svg";
                  alias = "@lm";
                };
                "NixOS Options" = {
                  template = "https://search.nixos.org/options";
                  params = {
                    channel = "unstable";
                    query = "{searchTerms}";
                  };
                  icon = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
                  alias = "@no";
                };
                "NixOS Packages" = {
                  template = "https://search.nixos.org/packages";
                  params = {
                    channel = "unstable";
                    query = "{searchTerms}";
                  };
                  icon = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
                  alias = "@np";
                };
                "NixOS Wiki" = {
                  template = "https://wiki.nixos.org/w/index.php";
                  params.search = "{searchTerms}";
                  icon = "https://wiki.nixos.org/favicon.ico";
                  alias = "@nw";
                };
                "Noogle" = {
                  template = "https://noogle.dev/q";
                  params.term = "{searchTerms}";
                  icon = "https://noogle.dev/favicon.png";
                  alias = "@ng";
                };
                "Diki" = {
                  template = "https://www.diki.pl/slownik-angielskiego";
                  params.q = "{searchTerms}";
                  icon = "https://www.diki.pl/images/favicon/diki/favicon-16x16.png";
                  alias = "@dk";
                };
                "Nerd Fonts" = {
                  template = "https://www.nerdfonts.com/cheat-sheet";
                  params.q = "{searchTerms}";
                  icon = "https://www.nerdfonts.com/assets/img/favicon.ico";
                  alias = "@nf";
                };
              };
            };
          };
        };

        niri = {
          inherit wallpaper;

          xkb = {
            layout = "pl";
            options = "caps:escape";
          };

          binds = {
            appLauncher = lib.getExe pkgs.fuzzel;
            calculator = termExec [(lib.getExe pkgs'.libqalculate)];
            diskUsageAnalyzer = termExec [(lib.getExe pkgs.dua) "i"];
            dismissNotifications = "${lib.getExe' pkgs.mako "makoctl"} dismiss -a";
            nextTrack = "${osd} --playerctl next";
            playPauseTrack = "${osd} --playerctl play-pause";
            previousTrack = "${osd} --playerctl previous";
            processManager = termExec [(lib.getExe pkgs.bottom) "-e"];
            stopTrack = "${osd} --playerctl stop";
            systemInfo = termExec' ["--wait-after-command"] [(lib.getExe pkgs.fastfetch)];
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
