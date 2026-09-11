{
  flake.homeModules.swayosd = {
    config,
    pkgs,
    ...
  }: {
    services.swayosd.enable = true;

    xdg.configFile."swayosd/config.toml".source =
      pkgs.writers.writeTOML "config.toml"
      {
        server = {
          min_brightness = 10;
          show_percentage = true;
          top_margin = 0.15;
        };
      };

    xdg.configFile."swayosd/style.css".text = with config.lib.stylix.colors.withHashtag; ''
      window#osd {
        background: ${base00};
        border-radius: 10px;
        border: 1px solid ${base0D};

        #container {
          margin: 5px 8px;
        }
      }
    '';
  };
}
