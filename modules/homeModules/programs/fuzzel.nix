{
  flake.homeModules.fuzzel = {
    config,
    lib,
    ...
  }: {
    options.prefs.fuzzel = {
      fontFamily = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.fuzzel;
      mkColors = builtins.mapAttrs (_: color: "${color}ff");
    in {
      programs.fuzzel = {
        enable = true;

        settings = {
          main = {
            dpi-aware = "no";
            font = "${cfg.fontFamily}:size=13:weight=medium";
            horizontal-pad = 12;
            inner-pad = 6;
            line-height = 34;
            lines = 6;
            placeholder = "Run";
            prompt = ''" ❱ "'';
            width = 42;
          };

          border = {
            radius = 16;
            selection-radius = 8;
            width = 1;
          };

          colors = with config.colorScheme.palette;
            (mkColors {
              background = base01;
              border = base04;
              counter = base0D;
              input = base07;
              match = base0B;
              message = base07;
              placeholder = base04;
              prompt = base0D;
              selection-match = base0B;
              selection-text = base07;
              text = base07;
            })
            // {
              selection = "#${base07}22";
            };
        };
      };
    };
  };
}
