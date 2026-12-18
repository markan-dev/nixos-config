{inputs, ...}: {
  flake.homeModules.mitos = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.mitos = {
      languages = {
        language = lib.mkOption {};
        language-server = lib.mkOption {};
      };
    };

    config = let
      cfg = config.prefs.mitos;
    in {
      home.packages = [
        inputs.mitos.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      xdg.configFile."mitos/languages.toml".source =
        pkgs.writers.writeTOML "languages.toml" cfg.languages;

      xdg.configFile."mitos/config.toml".source = pkgs.writers.writeTOML "config.toml" {
        theme = "onedark";
        editor = {
          cursor.highlight-line = true;
          icons = true;
          indent-guides.render = true;
          line-number = "relative";
          lsp.display-progress-messages = true;
          restore-session = false;
          scroll.padding = 30;
          statusline.mode.color = true;
          welcome-screen = false;

          rulers = {
            columns = [80];
            style = "glyph";
            character = "│";
          };

          soft-wrap = {
            enable = true;
            wrap-at-text-width = true;
          };

          trim-final-newlines = true;
          trim-trailing-whitespace = true;
        };
      };
    };
  };
}
