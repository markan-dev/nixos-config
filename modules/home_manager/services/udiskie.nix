{
  lib,
  osConfig,
  ...
}: let
  cfg = osConfig.custom.services.udiskie;
in {
  config = lib.mkIf cfg.enable {
    services.udiskie = {
      enable = true;
      tray = "never";
    };
  };
}
