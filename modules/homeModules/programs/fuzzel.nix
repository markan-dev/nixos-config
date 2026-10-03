{
  flake.homeModules.fuzzel = {
    config,
    lib,
    ...
  }: {
    options.prefs.fuzzel = {
      openInTerminal = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.fuzzel;
    in {
      programs.fuzzel = {
        enable = true;
        settings = {
          main = {
            dpi-aware = "no";
            horizontal-pad = 12;
            inner-pad = 6;
            line-height = 34;
            lines = 6;
            placeholder = "Run";
            terminal = cfg.openInTerminal;
            width = 42;
          };

          border = {
            radius = 16;
            selection-radius = 8;
            width = 1;
          };
        };
      };
    };
  };
}
