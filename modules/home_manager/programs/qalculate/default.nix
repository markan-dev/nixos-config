{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.qalculate;
in {
  options.custom.programs.qalculate = {
    enable = lib.mkEnableOption "qalculate";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [libqalculate];
    home.file.".config/qalculate/qalc.cfg".source = ./config.cfg;
  };
}
