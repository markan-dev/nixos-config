{
  flake.homeModules.nh = {
    lib,
    config,
    ...
  }: {
    options = {
      prefs.nh.flakeDir = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.nh;
    in {
      programs.nh = {
        enable = true;
        flake = cfg.flakeDir;
      };
    };
  };
}
