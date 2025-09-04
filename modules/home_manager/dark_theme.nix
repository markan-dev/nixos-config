{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.darkTheme;
in {
  options.custom.darkTheme = {
    enable = lib.mkEnableOption "darkTheme";
  };

  config = lib.mkIf cfg.enable {
    gtk = {
      enable = true;

      theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };

      iconTheme = {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
      };
    };

    home.sessionVariables = {
      GTK_THEME = "Adwaita:dark";
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk";
      style.name = "adwaita-dark";
    };

    dconf.settings."org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };
}
