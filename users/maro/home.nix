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
    android-studio
  ];

  custom = {
    common.enable = true;

    global = let
      flakeDir = "${config.home.homeDirectory}/nixos-config";
    in {
      inherit flakeDir;
      fontFamily = "JetBrainsMono Nerd Font";
      wallpaperPath = "${flakeDir}/files/wallpapers/watchtower.jpg";
    };

    hyprland = {
      enable = true;

      binds = {
        enable = true;
        vimMode = true;
      };

      autostartApps = with cfg.cmd; {
        "1" = workEditor;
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

    userDirs = [
      "Work"
      "School"
    ];

    pointerCursor = {
      enable = true;
      name = "Bibata-Modern-Ice";
    };

    programs = {
      zen-browser = {
        enable = true;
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
          "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = {
            urlId = "vimium-ff";
            privateMode = true;
          };
        };

        searchEngines = {
          "Startpage" = {
            template = "https://startpage.com/search";
            params.q = "{searchTerms}";
            icon = "https://www.startpage.com/favicon.ico";
            alias = "@sp";
          };
          "MyNixOS" = {
            template = "https://mynixos.com/search";
            params.q = "{searchTerms}";
            icon = "https://mynixos.com/favicon.ico";
            alias = "@mn";
          };
          "Noogle" = {
            template = "https://noogle.dev/q";
            params.term = "{searchTerms}";
            icon = "https://noogle.dev/favicon.png";
            alias = "@ng";
          };
        };
      };

      git = {
        enable = true;
        email = "marek.kandulski@proton.me";
        username = "supersas";
      };

      yazi = {
        enable = true;

        goToBinds = {
          f = {
            dir = cfg.flakeDir;
            desc = "Flake";
          };
          p.dir = "~/Pictures";
          s.dir = "~/School";
          w.dir = "~/Work";
        };
      };
    };
  };
}
