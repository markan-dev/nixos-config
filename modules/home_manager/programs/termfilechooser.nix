{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.termfilechooser;
  global = config.custom.global;
in {
  options.custom.programs.termfilechooser = {
    enable = lib.mkEnableOption "termfilechooser";
    defaultDir = lib.mkOption {};
  };

  config = lib.mkIf cfg.enable {
    xdg.portal = {
      enable = true;

      extraPortals = with pkgs; [
        xdg-desktop-portal-termfilechooser
        xdg-desktop-portal-gtk
      ];

      config.common = {
        "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
      };
    };

    home.sessionVariables = {
      GTK_USE_PORTAL = 1;
    };

    xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
      [filechooser]
      cmd = yazi-wrapper.sh
      default_dir = ${config.home.homeDirectory}
      env = TERMCMD = ${global.cmd.terminal} -T "filechooser" -e
    '';
  };
}
