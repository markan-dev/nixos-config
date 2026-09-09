{self, ...}: {
  flake.homeModules.element-desktop = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.element-desktop = {
      fontFamily = lib.mkOption {};
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.element-desktop;
    in {
      services.gnome-keyring.enable = true;
      programs.element-desktop = {
        enable = true;
        package = pkgs'.element-desktop;

        settings = {
          default_theme = "custom-dark";
          setting_defaults = {
            custom_themes = with config.colorScheme.palette; [
              {
                name = "dark";
                is_dark = true;

                fonts = {
                  general = cfg.fontFamily;
                  monospace = cfg.fontFamily;
                };

                colors = {
                  roomlist-separator-color = "#${base04}";
                  timeline-background-color = "#${base00}";
                  timeline-highlights-color = "#${base01}";
                };
              }
            ];
          };
        };
      };
    };
  };
}
