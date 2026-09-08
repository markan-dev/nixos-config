{
  flake.homeModules.swayidle = {
    config,
    lib,
    ...
  }: {
    options.prefs.swayidle = {
      lockScreen = lib.mkOption {};
      powerOffMonitors = lib.mkOption {};
      powerOnMonitors = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.swayidle;
    in {
      services.swayidle = {
        enable = true;
        events = {
          after-resume = cfg.powerOnMonitors;
          before-sleep = cfg.powerOffMonitors;
          lock = cfg.lockScreen;
        };
      };
    };
  };
}
