{
  lib,
  config,
  ...
}: let
  cfg = config.custom.hardware.bluetooth;
in {
  options.custom.hardware.bluetooth = {
    enable = lib.mkEnableOption "bluetooth";
  };

  config = lib.mkIf cfg.enable {
    hardware.bluetooth = {
      enable = true;

      settings = {
        Policy.AutoEnable = "true";

        General = {
          Name = config.custom.hostName;
          ControllerMode = "dual";
          FastConnectable = "true";
          Experimental = "true";
        };
      };
    };
  };
}
