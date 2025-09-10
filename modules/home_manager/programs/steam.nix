{
  lib,
  osConfig,
  ...
}: let
  cfg = osConfig.custom.programs.steam;
in {
  config = lib.mkIf cfg.enable {
    xdg.desktopEntries.steamPatched = {
      name = "Steam Patched";
      exec = "steam %U";
    };
  };
}
