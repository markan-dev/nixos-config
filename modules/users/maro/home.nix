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
      self.homeModules.common-features
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.fish
      self.homeModules.helix
      self.homeModules.keepassxc
      self.homeModules.lazygit
      self.homeModules.librewolf
      self.homeModules.sunsetr
      self.homeModules.udiskie
      self.homeModules.yazi
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      colorScheme = inputs.nix-colors.colorSchemes.onedark;

      services = {
        polkit-gnome.enable = true;
        ssh-agent.enable = true;
      };

      home = {
        packages = with pkgs; [
          audacity
          bluetui
          bottom
          decibels
          dua
          gimp
          gnome-disk-utility
          impala
          libreoffice-fresh
          loupe
          nh
          pkgs'.create-zip
          pkgs'.fastfetch
          pkgs'.fuzzel
          pkgs'.hyprlock
          pkgs'.kitty
          pkgs'.libqalculate
          pkgs'.mako
          pkgs'.new-dev-shell
          pkgs'.swayidle
          pkgs'.waybar
          pkgs'.wiremix
          rhythmbox
          showtime
          simple-scan
          tone
          papers
          zoxide
        ];

        sessionVariables = {
          NH_OS_FLAKE = "${config.home.homeDirectory}/nixos-config";
          EDITOR = lib.getExe pkgs'.helix;
          VISUAL = lib.getExe pkgs'.helix;
        };
      };

      prefs = {
        user = {
          username = "maro";
          dirs = ["Work" "Shortcuts" ".secrets"];
          wallpaper = ./wallpaper.png;
        };

        defaultApps = let
          terminal = lib.getExe pkgs'.kitty;
          openInTerminal = cmd: lib.concatStringsSep " " [terminal "-e" cmd];
        in {
          audioPlayer = lib.getExe pkgs.decibels;
          documentViewer = lib.getExe pkgs.papers;
          editor = openInTerminal (lib.getExe pkgs'.helix);
          fileExplorer = openInTerminal (lib.getExe pkgs.yazi);
          gitCli = openInTerminal "${lib.getExe pkgs'.lazygit} -p";
          imageEditor = lib.getExe pkgs.gimp;
          imageViewer = lib.getExe pkgs.loupe;
          terminal = lib.getExe pkgs'.kitty;
          videoPlayer = lib.getExe pkgs.showtime;
          webBrowser = lib.getExe pkgs'.librewolf;
        };

        fish.shellInit = ''
          zoxide init fish | source
        '';
      };
    };
  };
}
