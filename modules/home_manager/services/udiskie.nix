{
  lib,
  osConfig,
  ...
}: let
  osCfg = osConfig.custom.services.udiskie;
in {
  config = lib.mkIf osCfg.enable {
    services.udiskie = {
      enable = true;
      tray = "never";
    };
  };
}
