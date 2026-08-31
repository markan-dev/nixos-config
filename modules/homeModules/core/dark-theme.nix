{
  flake.homeModules.dark-theme = {
    pkgs,
    config,
    ...
  }: {
    dconf.settings."org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };

    gtk = {
      enable = true;
      theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };
      gtk4.theme = config.gtk.theme;
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk3";
      style.name = "gtk2";
    };
  };
}
