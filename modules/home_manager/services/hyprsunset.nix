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
        profile = [
          {
            time = "6:30";
            identity = true;
          }
          {
            time = "22:00";
            temperature = 4000;
            gamma = 0.8;
          }
        ];
      };
    };
  };
}
