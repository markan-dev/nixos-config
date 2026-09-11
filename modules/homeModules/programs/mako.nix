{
  flake.homeModules.mako = {
    config,
    lib,
    ...
  }: {
    options.prefs.mako = {
      fontFamily = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.mako;
    in {
      services.mako = {
        enable = true;

        settings = with config.colorScheme.palette; {
          background-color = "#${base01}";
          border-color = "#${base04}";
          border-radius = 10;
          border-size = 1;
          default-timeout = 4000;
          font = "${cfg.fontFamily} 13";
          format = ''<b>%s</b>\n<i>%b</i>'';
          history = false;
          icon-border-radius = 2;
          ignore-timeout = true;
          margin = "0,0,10";
          outer-margin = "0,16";
          padding = 20;
          text-color = "#${base09}";
          width = 400;
        };
      };
    };
  };
}
