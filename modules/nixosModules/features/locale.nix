{
  flake.nixosModules.locale = {
    lib,
    config,
    ...
  }: {
    options.prefs = {
      locale = lib.mkOption {};
    };

    config = let
      locale = config.prefs.locale;
    in {
      i18n = {
        defaultLocale = locale;
        extraLocaleSettings = {
          LC_ALL = locale;
        };
      };
    };
  };
}
