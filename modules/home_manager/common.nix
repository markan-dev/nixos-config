{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.common;
in {
  options.custom.common = {
    enable = lib.mkEnableOption "common";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      bluetui
      dua
      gimp3-with-plugins
      impala
      libreoffice-fresh
      pulseaudio
      tldr
      vlc
      wl-clip-persist
    ];

    programs = {
      bottom.enable = true;
      feh.enable = true;
      hyprshot.enable = true;
      mpv.enable = true;
      zathura.enable = true;
      zoxide.enable = true;
    };

    services = {
      gnome-keyring.enable = true;
      polkit-gnome.enable = true;
      ssh-agent.enable = true;
    };

    custom = {
      darkTheme.enable = true;
      defaultApps.enable = true;
      nixBuildCores = 0;
      pointerCursor.enable = true;
      shellAliases.enable = true;

      programs = {
        direnv.enable = true;
        element-desktop.enable = true;
        fastfetch.enable = true;
        fish.enable = true;
        git.enable = true;
        handlr-regex.enable = true;
        helix.enable = true;
        hyprlock.enable = true;
        hyprpicker.enable = true;
        kitty.enable = true;
        lazygit.enable = true;
        qalculate.enable = true;
        swaybg.enable = true;
        termfilechooser.enable = true;
        waybar.enable = true;
        wiremix.enable = true;
        wofi.enable = true;
        yazi.enable = true;
        zen-browser.enable = true;
      };

      services = {
        dunst.enable = true;
        hypridle.enable = true;
        hyprsunset.enable = true;
      };
    };
  };
}
