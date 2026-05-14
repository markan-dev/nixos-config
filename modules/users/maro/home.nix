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
      inputs.nix-colors.homeManagerModules.default
      self.homeModules.bottom
      self.homeModules.common-features
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.fastfetch
      self.homeModules.feh
      self.homeModules.fish
      self.homeModules.fuzzel
      self.homeModules.git
      self.homeModules.helix
      self.homeModules.hyprlock
      self.homeModules.kitty
      self.homeModules.lazygit
      self.homeModules.mako
      self.homeModules.mpv
      self.homeModules.polkit-gnome
      self.homeModules.ssh-agent
      self.homeModules.sunsetr
      self.homeModules.udiskie
      self.homeModules.waybar
      self.homeModules.wiremix
      self.homeModules.yazi
      self.homeModules.zathura
      self.homeModules.zen-browser
      self.homeModules.zoxide
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      fontFamily = "JetBrainsMono Nerd Font";
      flakeDir = "${config.home.homeDirectory}/nixos-config";
      userDirs = [
        "School"
        "Work"
      ];

      audioController = "${terminal} -e ${lib.getExe pkgs.wiremix}";
      audioPlayer = "${terminal} -e ${lib.getExe pkgs.mpv}";
      bluetoothCli = "${terminal} -e ${lib.getExe pkgs.bluetui}";
      documentViewer = lib.getExe pkgs.zathura;
      editor = "${terminal} -e ${terminalEditor}";
      fileExplorer = "${terminal} -e ${lib.getExe pkgs.yazi}";
      gitCli = "${terminal} -e ${lib.getExe pkgs.lazygit} -p";
      imageEditor = lib.getExe pkgs.krita;
      imageViewer = "${lib.getExe pkgs.feh} -d -.";
      networkManager = "${terminal} -e ${lib.getExe pkgs.impala}";
      terminal = lib.getExe pkgs.kitty;
      terminalEditor = lib.getExe pkgs'.helix;
      videoPlayer = lib.getExe pkgs.mpv;
      webBrowser = lib.getExe pkgs'.zen-browser;
    in {
      colorScheme = inputs.nix-colors.colorSchemes.onedark;

      home = {
        packages = with pkgs; [
          pkgs'.libqalculate
          bluetui
          dua
          gimp3-with-plugins
          impala
          libreoffice-fresh
          nh
          parted
          simple-scan
          vlc
        ];

        shellAliases = {
          nud = "sudo nix flake update --flake ${flakeDir}";
          nrb = "${lib.getExe pkgs.nh} os switch ${flakeDir} -j 24";
          ncg = "${lib.getExe pkgs.nh} clean all --no-gcroots";
          nds = "${lib.getExe pkgs'.new-dev-shell} ${flakeDir}";
        };
      };

      prefs = {
        user = {
          inherit
            fontFamily
            terminal
            terminalEditor
            ;
          username = "maro";
          dirs = userDirs;
          wallpaper = ./wallpaper.png;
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

        pointer-cursor = {
          name = "Bibata-Modern-Ice";
          package = pkgs.bibata-cursors;
        };

        git.user = {
          name = "markan";
          email = "marek.kandulski@proton.me";
        };

        direnv.whitelist = userDirs;

        element-desktop = {inherit fontFamily;};
        fuzzel = {inherit fontFamily;};
        hyprlock = {inherit fontFamily;};
        kitty = {inherit fontFamily;};
        mako = {inherit fontFamily;};
        zen-browser = {inherit fontFamily;};

        lazygit = {inherit terminalEditor;};

        waybar = {
          inherit
            audioController
            bluetoothCli
            fontFamily
            networkManager
            ;
        };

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
      };
    };
  };
}
