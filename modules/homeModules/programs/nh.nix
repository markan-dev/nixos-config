{
  flake.homeModules.nh = {
    config,
    lib,
    ...
  }: {
    options.prefs.nh = {
      flakeDir = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.nh;
    in {
      programs.nh = {
        enable = true;
        osFlake = cfg.flakeDir;
      };

      home.sessionVariables = {
        NH_SHOW_ACTIVATION_LOGS = 1;
      };
    };
  };
}
