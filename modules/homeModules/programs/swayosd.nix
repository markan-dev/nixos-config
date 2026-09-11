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
        background: ${base01};
        border-radius: 10px;
        border: 1px solid ${base04};

        #container {
          margin: 10px;
        }

        image,
        label {
          color: ${base09};
        }

        trough,
        segment,
        progress,
        segment.active {
          background: ${base09};
        }

        image {
          -gtk-icon-transform: scale(0.5);
        }
      }
    '';
  };
}
