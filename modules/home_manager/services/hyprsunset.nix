{
  lib,
  config,
  ...
}: let
  cfg = config.custom.services.hyprsunset;
in {
  options.custom.services.hyprsunset = {
    enable = lib.mkEnableOption "hyprsunset";
  };

  config = lib.mkIf cfg.enable {
    services.hyprsunset = {
      enable = true;
      settings = {
        max-gamma = 150;

        profile = [
          {
            time = "6:30";
            identity = true;
          }
          {
            time = "22:00";
            temperature = 5000;
            gamma = 0.8;
          }
        ];
      };
    };
  };
}
