{
  flake.homeModules.fuzzel = {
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
}
