{self, ...}: {
  flake.homeModules.zen-browser = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      zen-browser.devTools = lib.mkOption {default = false;};
    };

    config = let
      devTools = config.prefs.zen-browser.devTools;
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      serialize = c:
        if builtins.isString c
        then ''"${c}"''
        else if lib.isBool c
        then
          if c
          then "true"
          else "false"
        else toString c;

      mkPreferences = prefs:
        prefs
        |> lib.mapAttrsToList (n: v: ''user_pref("${n}", ${serialize v});'')
        |> lib.concatLines;
    in {
      home.packages = [
        pkgs'.zen-browser
      ];

      xdg.configFile = {
        "zen/profiles.ini".text = lib.generators.toINI {} {
          General = {
            StartWithLastProfile = 1;
            Version = 2;
          };

          Profile0 = {
            Default = 1;
            IsRelative = 1;
            Name = "default";
            Path = "default";
          };
        };

        "zen/default/user.js".text = with config.colorScheme.palette;
          mkPreferences {
            "cookiebanners.service.mode" = 2;
            "cookiebanners.service.mode.privateBrowsing" = 2;
            "devtools.chrome.enabled" = devTools;
            "devtools.debugger.remote-enabled" = devTools;
            "devtools.toolbox.host" = "right";
            "devtools.toolbox.sidebar.width" = 400;
            "privacy.donottrackheader.enabled" = true;
            "privacy.firstparty.isolate" = true;
            "zen.theme.accent-color" = "#${base0D}";
            "zen.view.compact.hide-tabbar" = true;
            "zen.view.compact.hide-toolbar" = true;
            "zen.view.grey-out-inactive-windows" = false;
            "zen.view.sidebar-expanded" = false;
            "zen.view.use-single-toolbar" = false;
            "zen.welcome-screen.seen" = true;
            "zen.widget.linux.transparency" = true;
          };
      };
    };
  };
}
