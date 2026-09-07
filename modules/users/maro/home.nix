{
  self,
  inputs,
  ...
}: {
  flake.homeModules.maroUser = {
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.nix-colors.homeManagerModules.default
      self.homeModules.default-apps
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.ghostty
      self.homeModules.helix
      self.homeModules.keepassxc
      self.homeModules.lazygit
      self.homeModules.librewolf
      self.homeModules.shell
      self.homeModules.sunsetr
      self.homeModules.theme
      self.homeModules.udiskie
      self.homeModules.user
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      terminal = lib.getExe pkgs.ghostty;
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
        gimp
        gnome-disk-utility
        impala
        libreoffice-stable
        loupe
        nh
        papers
        pkgs'.create-zip
        pkgs'.fastfetch
        pkgs'.fuzzel
        pkgs'.git
        pkgs'.hyprlock
        pkgs'.libqalculate
        pkgs'.mako
        pkgs'.new-dev-shell
        pkgs'.swayidle
        pkgs'.waybar
        pkgs'.wiremix
        showtime
        simple-scan
      ];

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
