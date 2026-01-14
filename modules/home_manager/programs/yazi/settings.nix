{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.yazi;
in {
  programs.yazi.settings = lib.mkIf cfg.enable {
    mgr = {
      scrolloff = 255;
      ratio = [1 2 3];
    };
  };
}
