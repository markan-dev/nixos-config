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
      handlr-regex
      hyprshot
      hyprsunset
      impala
      libqalculate
      libreoffice-fresh
      mpd
      nano
      rmpc
      wiremix
      wl-clip-persist
      zathura
    ];

    programs = {
      bottom.enable = true;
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
      shellAliases.enable = true;

      programs = {
        element-desktop.enable = true;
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
      };

      services = {
        dunst.enable = true;
        hypridle.enable = true;
        udiskie.enable = true;
      };
    };
  };
}
