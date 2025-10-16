{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.docker;
in {
  options.custom.programs.docker = {
    enable = lib.mkEnableOption "docker";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      docker-compose
      docker-buildx
    ];

    virtualisation.docker = {
      enable = false;

      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
  };
}
