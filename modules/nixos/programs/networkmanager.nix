{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.networkmanager;
in {
  options.custom.programs.networkmanager = {
    enable = lib.mkEnableOption "networkmanager";
    iwd = lib.mkOption {default = false;};
  };

  config = lib.mkIf cfg.enable {
    networking =
      {
        networkmanager.enable = true;
      }
      // lib.optionalAttrs cfg.iwd {
        wireless.iwd.enable = true;
        networkmanager.wifi.backend = "iwd";
      };
  };
}
