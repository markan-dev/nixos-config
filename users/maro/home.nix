{
  pkgs,
  config,
  inputs,
  ...
}: let
  cfg = config.custom.global;
in {
  colorScheme = inputs.nix-colors.colorSchemes.onedark;

  home.packages = with pkgs; [
    libreoffice-fresh
    nerd-fonts.jetbrains-mono
    vlc
  ];

  custom = {
    common.enable = true;

    global = let
      flakeDir = "${config.home.homeDirectory}/nixos-config";
    in rec {
      inherit flakeDir;
      fontFamily = "JetBrainsMono Nerd Font";
      wallpaperPath = "${flakeDir}/files/wallpapers/custom.png";
    };

    userDirs = [
      "Pictures"
      "School"
      "Videos"
      "Work"
    ];

    programs = {
      hyprland = {
        binds = {
          enable = true;
          vimMode = true;
        };

        autostartApps = with cfg.cmd; {
          "1" = editor;
          "2" = webBrowser;
          "3" = terminal;
          "4" = matrixCli;
        };

        input = {
          layout = "pl";
          options = "caps:escape";
          disableTouchpadWhileTyping = false;
        };
      };

      direnv.whitelist = [
        "School"
        "Work"
        cfg.flakeDir
      ];

      nixvim.sessionDirs = [
        "School/*"
        "Work/*"
      ];

      zen-browser = {
        clearCookies = true;
        defaultSearchEngine = "Startpage";

        dns = {
          enable = true;
          provider = "https://firefox.dns.nextdns.io/";
        };

        extensions = {
          "78272b6fa58f4a1abaac99321d503a20@proton.me" = {
            urlId = "proton-pass";
            pin = true;
            privateMode = true;
          };
          "uBlock0@raymondhill.net" = {
            urlId = "ublock-origin";
            pin = true;
            privateMode = true;
          };
          "7esoorv3@alefvanoon.anonaddy.me" = {
            urlId = "libredirect";
            pin = true;
            privateMode = true;
          };
          "CanvasBlocker@kkapsner.de" = {
            urlId = "canvasblocker";
            pin = true;
            privateMode = true;
          };
          "2.0@disconnect.me" = {
            urlId = "disconnect";
            pin = true;
            privateMode = true;
          };
        };

        searchEngines = {
          Startpage = {
            template = "https://startpage.com/search";
            params.q = "{searchTerms}";
            icon = "https://www.startpage.com/favicon.ico";
            alias = "@sp";
          };
          MyNixOS = {
            template = "https://mynixos.com/search";
            params.q = "{searchTerms}";
            icon = "https://mynixos.com/favicon.ico";
            alias = "@mn";
          };
          Noogle = {
            template = "https://noogle.dev/q";
            params.term = "{searchTerms}";
            icon = "https://noogle.dev/favicon.png";
            alias = "@ng";
          };
          NixVim = {
            template = "https://nix-community.github.io/nixvim/search";
            params.query = "{searchTerms}";
            icon = "https://nix-community.github.io/nixvim/search/favicon.ico";
            alias = "@nv";
          };
          LibreTranslate = {
            template = "https://libretranslate.com";
            params = {
              source = "pl";
              target = "en";
              q = "{searchTerms}";
            };
            icon = "https://libretranslate.com/static/favicon.ico";
            alias = "@lt";
          };
          NerdFonts = {
            template = "https://www.nerdfonts.com/cheat-sheet";
            params.q = "{searchTerms}";
            icon = "https://www.nerdfonts.com/assets/img/favicon.ico";
            alias = "@nf";
          };
        };
      };

      git = {
        email = "marek.kandulski@proton.me";
        username = "supersas";
      };

      yazi = {
        goToBinds = {
          "f" = {
            dir = cfg.flakeDir;
            desc = "Flake";
          };
          "p" = {
            dir = "~/Pictures";
          };
          "s" = {
            dir = "~/School";
          };
          "w" = {
            dir = "~/Work";
          };
          "v" = {
            dir = "~/Videos";
          };
        };
      };
    };
  };
}
