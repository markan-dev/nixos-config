{
  flake.homeModules.zen-browser = {
    lib,
    config,
    ...
  }: {
    options.prefs = {
      zen-browser = {
        devMode = lib.mkOption {default = false;};
      };
    };

    config = let
      cfg = config.prefs.zen-browser;
      profileName = "default";
      stringify = c:
        if builtins.isBool c
        then
          if c
          then "true"
          else "false"
        else if builtins.isInt c || builtins.isFloat c
        then toString c
        else ''"${c}"'';
      mkPreferences = prefs:
        prefs
        |> lib.mapAttrsToList (n: v: ''user_pref("${n}", ${stringify v});'')
        |> lib.concatLines;
    in {
      xdg.configFile = {
        "zen/profiles.ini".text = ''
          [General]
          StartWithLastProfile=1
          Version=2

          [Profile0]
          Default=1
          IsRelative=1
          Name=${profileName}
          Path=${profileName}
        '';

        "zen/${profileName}/user.js".text = mkPreferences {
          "devtools.toolbox.host" = "right";
          "devtools.toolbox.sidebar.width" = 400;
          "zen.view.compact.hide-tabbar" = true;
          "zen.view.compact.hide-toolbar" = true;
          "zen.view.grey-out-inactive-windows" = false;
          "zen.view.sidebar-expanded" = false;
          "zen.view.use-single-toolbar" = false;
          "zen.welcome-screen.seen" = true;
          "zen.widget.linux.transparency" = true;
          "devtools.chrome.enabled" = cfg.devMode;
          "devtools.debugger.remote-enabled" = cfg.devMode;
        };
      };
    };
  };
}
