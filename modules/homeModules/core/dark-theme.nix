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
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };
      gtk4.theme = config.gtk.theme;
    };

    qt = {
      enable = true;
      platformTheme.name = "kvantum";
      style.name = "kvantum";
    };
  };
}
