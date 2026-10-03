{
  flake.homeModules.yazi = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.yazi.filechooser = {
      openInTerminal = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.yazi.filechooser;
      toIni = lib.generators.toINI {};
    in {
      xdg = {
        portal = {
          extraPortals = [
            pkgs.xdg-desktop-portal-termfilechooser
          ];

          config.common."org.freedesktop.impl.portal.FileChooser" = [
            "termfilechooser"
          ];
        };

        configFile."xdg-desktop-portal-termfilechooser/config".text = toIni {
          filechooser = {
            cmd = "yazi-wrapper.sh";
            default_dir = config.home.homeDirectory;
            env = "TERMCMD=${cfg.openInTerminal}";
            open_mode = "suggested";
            save_mode = "last";
          };
        };
      };
    };
  };
}
