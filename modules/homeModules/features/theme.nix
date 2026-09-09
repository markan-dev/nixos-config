{
  flake.homeModules.theme = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.theme = {
      fontFamily = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.theme;
    in {
      home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        name = "Bibata-Modern-Ice";
        package = pkgs.bibata-cursors;
        size = 24;
      };

      dconf.settings."org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };

      gtk = {
        enable = true;
        font.name = cfg.fontFamily;
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome-themes-extra;
        };
        gtk4.theme = null;
      };

      qt = {
        enable = true;
        platformTheme.name = "gtk3";
        style.name = "adwaita-dark";
      };
    };
  };
}
