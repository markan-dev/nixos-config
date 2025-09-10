{
  lib,
  config,
  ...
}: let
  cfg = config.custom.services.udiskie;
in {
  options.custom.services.udiskie = {
    enable = lib.mkEnableOption "udiskie";
  };

  config = lib.mkIf cfg.enable {
    services.udisks2.enable = true;
  };
}
