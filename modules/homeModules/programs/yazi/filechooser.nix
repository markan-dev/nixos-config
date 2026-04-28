{
  flake.homeModules.yazi-filechooser = {
    config,
    pkgs,
    ...
  }: {
    xdg = {
      configFile."xdg-desktop-portal-termfilechooser/config".text = ''
        [filechooser]
        cmd = yazi-wrapper.sh
        default_dir = ${config.home.homeDirectory}
        env = TERMCMD = $TERMINAL -T "filechooser" -e
      '';

      portal = {
        enable = true;

        extraPortals = with pkgs; [
          xdg-desktop-portal-termfilechooser
        ];

        config.common = {
          "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
        };
      };
    };

    home.sessionVariables = {
      GTK_USE_PORTAL = 1;
    };
  };
}
