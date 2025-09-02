{ lib, config, ... }:
let
  cfg = config.custom.programs.zen-browser;
in
{
  config = lib.mkIf cfg.enable {
    home.file.".zen/${cfg.profileName}/user.js".text =
      let
        stringify =
          with builtins;
          c:
          if isBool c then
            if c then "true" else "false"
          else if isInt c || isFloat c then
            toString c
          else
            ''"${c}"'';
        mkPreference = n: v: ''user_pref("${n}", ${stringify v});'';
        mkPreferences = prefs: prefs |> lib.mapAttrsToList mkPreference |> lib.concatLines;
      in
      with config.colorScheme.palette;
      mkPreferences (
        {
          "devtools.toolbox.host" = "left";
          "devtools.toolbox.sidebar.width" = 400;
          "zen.theme.accent-color" = "#${base0D}";
          "zen.view.compact.hide-tabbar" = true;
          "zen.view.compact.hide-toolbar" = true;
          "zen.view.grey-out-inactive-windows" = false;
          "zen.view.sidebar-expanded" = false;
          "zen.view.use-single-toolbar" = false;
          "zen.welcome-screen.seen" = true;
          "zen.widget.linux.transparency" = true;
        }
        // lib.optionalAttrs cfg.browserDevTools {
          "devtools.chrome.enabled" = true;
          "devtools.debugger.remote-enabled" = true;
        }
      );
  };
}
