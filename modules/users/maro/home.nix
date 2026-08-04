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
      self.homeModules.direnv
      self.homeModules.element-desktop
      self.homeModules.fish
      self.homeModules.helix-snippets
      self.homeModules.keepassxc
      self.homeModules.lazygit
      self.homeModules.librewolf
      self.homeModules.polkit-gnome
      self.homeModules.ssh-agent
      self.homeModules.sunsetr
      self.homeModules.udiskie
      self.homeModules.yazi-desktop-entry
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      colorScheme = inputs.nix-colors.colorSchemes.onedark;

      home = {
        packages = with pkgs; [
          audacity
          bluetui
          bottom
          dua
          gimp
          impala
          libreoffice-fresh
          mpv
          nh
          parted
          pkgs'.create-zip
          pkgs'.fastfetch
          pkgs'.feh
          pkgs'.fuzzel
          pkgs'.helix
          pkgs'.hyprlock
          pkgs'.kitty
          pkgs'.libqalculate
          pkgs'.mako
          pkgs'.new-dev-shell
          pkgs'.swayidle
          pkgs'.waybar
          pkgs'.wiremix
          pkgs'.yazi
          simple-scan
          vlc
          zathura
          zoxide
        ];

        sessionVariables = {
          NH_OS_FLAKE = "${config.home.homeDirectory}/nixos-config";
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
          audioPlayer = openInTerminal (lib.getExe pkgs.mpv);
          documentViewer = lib.getExe pkgs.zathura;
          editor = openInTerminal (lib.getExe pkgs'.helix);
          fileExplorer = openInTerminal (lib.getExe pkgs'.yazi);
          gitCli = openInTerminal "${lib.getExe pkgs'.lazygit} -p";
          imageEditor = lib.getExe pkgs.gimp;
          imageViewer = lib.getExe pkgs'.feh;
          terminal = lib.getExe pkgs'.kitty;
          videoPlayer = lib.getExe pkgs.mpv;
          webBrowser = lib.getExe pkgs'.librewolf;
        };

        fish.shellInit = ''
          zoxide init fish | source
        '';
      };
    };
  };
}
