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
          default-timeout = 4000;
          font = "${cfg.fontFamily} 13";
          format = ''<b>%s</b>\n<i>%b</i>'';
          history = false;
          icon-border-radius = 2;
          ignore-timeout = true;
          margin = "0,0,10";
          outer-margin = "0,16";
          padding = 20;
          text-color = "#${base0D}";
          width = 400;

          "category=system" = {
            text-color = "#${base09}";
          };

          "category=player" = {
            text-color = "#${base0C}";
            default-timeout = 2000;
          };

          "category=audio" = {
            default-timeout = 1000;
            format = ''<b>%s</b>'';
            padding = "5,10";
            progress-color = "over #${base0B}60";
            text-color = "#${base0B}";
          };

          "category=brightness" = {
            default-timeout = 1000;
            format = ''<b>%s</b>'';
            padding = "5,10";
            progress-color = "over #${base0A}60";
            text-color = "#${base0A}";
          };
        };
      };
    };
  };
}
