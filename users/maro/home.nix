{
  pkgs,
  config,
  inputs,
  ...
}:
let
  cfg = config.custom.global;
in
{
  imports = [
    ./cmd.nix
    ./scripts.nix
  ];

  colorScheme = inputs.nix-colors.colorSchemes.onedark;

  home.packages = with pkgs; [
    bluetui
    dua
    gimp3-with-plugins
    handlr-regex
    hyprshot
    hyprsunset
    impala
    libqalculate
    libreoffice-fresh
    nano
    nerd-fonts.jetbrains-mono
    wiremix
    wl-clip-persist
    zathura
  ];

  programs = {
    bottom.enable = true;
    element-desktop.enable = true;
    feh.enable = true;
    mpv.enable = true;
  };

  services = {
    polkit-gnome.enable = true;
  };

  custom = {
    darkTheme.enable = true;
    defaultApps.enable = true;
    nixBuildCores = 0;
    nixShellAliases.enable = true;

    global =
      let
        flakeUrl = "https://codeberg.org/supersas/nixos-config";
      in
      {
        inherit flakeUrl;
        fontFamily = "JetBrainsMono Nerd Font";
        wallpaperPath = builtins.fetchurl {
          url = "${flakeUrl}/raw/commit/d42544411b3c84abf7c46b7199ae58076c1ef824/files/wallpaper.webp";
          sha256 = "1h1fzsvm7y1dh3ac3gjlj0lhv3qfn77jwdfksddv4q6h3b3jjwjr";
        };
      };

    hyprland = {
      enable = true;

      input = {
        layout = "pl";
        options = "caps:escape";
        disableTouchpadWhileTyping = false;
      };

      autostartApps = with cfg.cmd; {
        "1" = workEditor;
        "2" = webBrowser;
        "3" = terminal;
        "4" = matrixCli;
      };

      binds = {
        enable = true;
        vimMode = true;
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
      fastfetch.enable = true;
      fish.enable = true;
      hyprlock.enable = true;
      hyprpicker.enable = true;
      kitty.enable = true;
      lazygit.enable = true;
      swaybg.enable = true;
      termfilechooser.enable = true;
      waybar.enable = true;
      wofi.enable = true;
      zed-editor.enable = true;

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
          };
          "uBlock0@raymondhill.net" = {
            urlId = "ublock-origin";
            pin = true;
          };
          "7esoorv3@alefvanoon.anonaddy.me" = {
            urlId = "libredirect";
            pin = true;
          };
          "CanvasBlocker@kkapsner.de" = {
            urlId = "canvasblocker";
            pin = true;
          };
          "2.0@disconnect.me" = {
            urlId = "disconnect";
            pin = true;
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
          p.dir = "~/Pictures";
          s.dir = "~/School";
          w.dir = "~/Work";
        };
      };
    };

    services = {
      dunst.enable = true;
      hypridle.enable = true;
      udiskie.enable = true;
    };
  };
}
