{
  flake.homeModules.pointer-cursor = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      pointer-cursor = {
        name = lib.mkOption {};
        package = lib.mkOption {};
      };
    };

    config = {
      home.pointerCursor =
        {
          gtk.enable = true;
          size = 24;
        }
        // config.prefs.pointer-cursor;
    };
  };
}
