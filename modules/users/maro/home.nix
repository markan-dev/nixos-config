{
  self,
  inputs,
  ...
}: {
  flake.homeModules.maroUser = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      self.homeModules.common-features

      self.homeModules.direnv
      self.homeModules.fastfetch
      self.homeModules.fish
      self.homeModules.git
      self.homeModules.helix
      self.homeModules.kitty
      self.homeModules.lazygit
      self.homeModules.yazi
      self.homeModules.yazi-filechooser
      self.homeModules.zen-browser
    ];

    config = let
      system = pkgs.stdenv.hostPlatform.system;
      pkgs' = self.packages.${system};
    in {
      home.packages = with pkgs; [
        pkgs'.libqalculate
        pkgs'.wiremix
        pkgs'.feh
        nerd-fonts.jetbrains-mono
        bluetui
        fd
        ripgrep
        croc
        dua
        gimp3-with-plugins
        impala
        bottom
        element-desktop
        mpv
        zathura
        zoxide
        libreoffice-fresh
        pulseaudio
        tldr
        vlc
      ];

      prefs = let
        fontFamily = "JetBrainsMono Nerd Font";
        flakeDir = "${config.home.homeDirectory}/nixos-config";
        userDirs = [
          "School"
          "Work"
        ];

        audioPlayer = "${terminal} -e ${lib.getExe pkgs.mpv}";
        createZip = "${terminal} -e ${lib.getExe pkgs'.create-zip}";
        documentViewer = lib.getExe pkgs.zathura;
        editor = "${terminal} -e ${lib.getExe pkgs.helix}";
        fileExplorer = "${terminal} -e ${lib.getExe pkgs.yazi}";
        gitCli = "${terminal} -e ${lib.getExe pkgs.lazygit}";
        imageEditor = lib.getExe pkgs.gimp3-with-plugins;
        imageViewer = lib.getExe pkgs'.feh;
        terminal = lib.getExe pkgs.kitty;
        videoPlayer = lib.getExe pkgs.mpv;
        webBrowser = lib.getExe inputs.zen-browser.packages.${system}.default;
      in {
        inherit flakeDir;

        user = {
          username = "maro";
          dirs = userDirs;
          inherit fontFamily editor terminal;
        };

        kitty = {
          inherit fontFamily;
        };

        git = {
          username = "markan";
          email = "marek.kandulski@proton.me";
        };

        direnv.whitelist = userDirs ++ [config.prefs.flakeDir];

        yazi = {
          goToBinds = {
            "f" = {
              dir = flakeDir;
              desc = "Flake";
            };
            "p".dir = "~/Pictures";
            "s".dir = "~/School";
            "w".dir = "~/Work";
            "v".dir = "~/Videos";
          };

          openers = {
            inherit
              audioPlayer
              documentViewer
              gitCli
              imageEditor
              imageViewer
              videoPlayer
              webBrowser
              createZip
              ;
          };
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
        zen-browser = {
          defaultSearchEngine = "Startpage";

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
            "jid1-MnnxcxisBPnSXQ@jetpack" = {
              urlId = "privacy-badger17";
              pin = true;
              privateMode = true;
            };
            "CanvasBlocker@kkapsner.de" = {
              urlId = "canvasblocker";
              pin = true;
              privateMode = true;
            };
          };
        };
      };
    };
  };
}
