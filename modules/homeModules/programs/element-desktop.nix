{self, ...}: {
  flake.homeModules.element-desktop = {
    config,
    pkgs,
    ...
  }: {
    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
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

                fonts = let
                  fontFamily = "JetBrainsMono Nerd Font";
                in {
                  general = fontFamily;
                  monospace = fontFamily;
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
