{
  lib,
  osConfig,
  ...
}: let
  osCfg = osConfig.custom.programs.steam;
in {
  config = lib.mkIf osCfg.enable {
    xdg.desktopEntries.steamPatched = {
      name = "Steam Patched";
      exec = "steam %U";
    };
  };
}
