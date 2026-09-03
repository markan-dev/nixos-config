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
      self.homeModules.dark-theme
      self.homeModules.default-apps
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.helix
      self.homeModules.keepassxc
      self.homeModules.lazygit
      self.homeModules.librewolf
      self.homeModules.nushell
      self.homeModules.pointer-cursor
      self.homeModules.starship
      self.homeModules.sunsetr
      self.homeModules.udiskie
      self.homeModules.user
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      terminal = lib.getExe pkgs'.kitty;
      openInTerminal = cmd: lib.concatStringsSep " " [terminal "-e" cmd];

      audioPlayer = lib.getExe pkgs.decibels;
      documentViewer = lib.getExe pkgs.papers;
      editor = openInTerminal terminalEditor;
      fileExplorer = openInTerminal (lib.getExe pkgs.yazi);
      gitCli = openInTerminal "${lib.getExe pkgs'.lazygit} -p";
      imageEditor = lib.getExe pkgs.gimp;
      imageViewer = lib.getExe pkgs.loupe;
      terminalEditor = lib.getExe pkgs'.helix;
      videoPlayer = lib.getExe pkgs.showtime;
      webBrowser = lib.getExe pkgs'.librewolf;
    in {
      colorScheme = inputs.nix-colors.colorSchemes.onedark;

      programs = {
        zoxide.enable = true;
        fzf.enable = true;
      };

      services = {
        polkit-gnome.enable = true;
        ssh-agent.enable = true;
      };

      gtk = {
        enable = true;
        font.name = "JetBrainsMono Nerd Font";
      };

      home.packages = with pkgs; [
        bluetui
        bottom
        decibels
        dua
        eartag
        ffmpeg
        gimp
        gnome-disk-utility
        impala
        libreoffice-fresh
        loupe
        nh
        papers
        pkgs'.create-zip
        pkgs'.fastfetch
        pkgs'.fuzzel
        pkgs'.git
        pkgs'.hyprlock
        pkgs'.kitty
        pkgs'.libqalculate
        pkgs'.mako
        pkgs'.new-dev-shell
        pkgs'.swayidle
        pkgs'.waybar
        pkgs'.wiremix
        showtime
        simple-scan
      ];

      programs.nushell.environmentVariables = {
        NH_OS_FLAKE = "${config.home.homeDirectory}/nixos-config";
        EDITOR = editor;
        VISUAL = editor;
      };

      prefs = {
        user = {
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

        yazi = {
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
}
