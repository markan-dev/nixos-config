{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.docker;
in {
  options.custom.programs.docker = {
    enable = lib.mkEnableOption "docker";
  };

  config = lib.mkIf cfg.enable {
    virtualisation.docker = {
      enable = false;

      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
  };
}
