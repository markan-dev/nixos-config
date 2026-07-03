{
  flake.homeModules.dark-theme = {pkgs, ...}: {
    gtk = let
      theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };
    in {
      enable = true;

      inherit theme;
      gtk4 = {inherit theme;};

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
      platformTheme.name = "gtk3";
      style.name = "adwaita-dark";
    };

    dconf.settings."org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };
}
