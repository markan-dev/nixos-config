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
      self.homeModules.calcure
      self.homeModules.common-features
      self.homeModules.element-desktop
      self.homeModules.fish
      self.homeModules.fuzzel
      self.homeModules.git
      self.homeModules.helix
      self.homeModules.hyprlock
      self.homeModules.keepassxc
      self.homeModules.kitty
      self.homeModules.lazygit
      self.homeModules.mako
      self.homeModules.polkit-gnome
      self.homeModules.ssh-agent
      self.homeModules.sunsetr
      self.homeModules.swayidle
      self.homeModules.udiskie
      self.homeModules.waybar
      self.homeModules.yazi
      self.homeModules.zen-browser
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      fontFamily = "JetBrainsMono Nerd Font";
      flakeDir = "${config.home.homeDirectory}/nixos-config";

      audioController = "${terminal} -e ${lib.getExe pkgs'.wiremix}";
      audioPlayer = "${terminal} -e ${lib.getExe pkgs.mpv}";
      bluetoothCli = "${terminal} -e ${lib.getExe pkgs.bluetui}";
      calendar = "${terminal} -e ${lib.getExe pkgs.calcure}";
      documentViewer = lib.getExe pkgs.zathura;
      editor = "${terminal} -e ${terminalEditor}";
      fileExplorer = "${terminal} -e ${lib.getExe pkgs'.yazi}";
      gitCli = "${terminal} -e ${lib.getExe pkgs'.lazygit} -p";
      imageEditor = lib.getExe pkgs'.gimp;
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
          audacity
          bluetui
          bottom
          devenv
          dua
          feh
          impala
          libreoffice-fresh
          mpv
          nh
          parted
          pkgs'.fastfetch
          pkgs'.gimp
          pkgs'.helix
          pkgs'.libqalculate
          pkgs'.wiremix
          secretspec
          simple-scan
          vlc
          zathura
          zoxide
        ];

        shellAliases = {
          nud = "sudo nix flake update --flake ${flakeDir}";
          nrb = "${lib.getExe pkgs.nh} os switch ${flakeDir}";
          ncg = "${lib.getExe pkgs.nh} clean all";
          nde = "${lib.getExe pkgs'.new-dev-env} ${flakeDir}";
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
          dirs = ["Work" "Shortcuts" ".secrets"];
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

        fish.shellInit = ''
          devenv hook fish | source
          zoxide init fish | source
        '';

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
            calendar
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
            "s".dir = "~/Shortcuts";
            "w".dir = "~/Work";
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
