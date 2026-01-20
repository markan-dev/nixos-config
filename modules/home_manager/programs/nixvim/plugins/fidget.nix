{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.fidget = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      progress = {
        display.priority = 3000;
      };
    };
  };
}
