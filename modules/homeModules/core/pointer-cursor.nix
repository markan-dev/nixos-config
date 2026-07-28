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
      home.pointerCursor = with config.prefs.pointer-cursor; {
        inherit name package;
        enable = true;
        gtk.enable = true;
        size = 24;
      };
    };
  };
}
