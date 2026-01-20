{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.which-key = lib.mkIf cfg.enable {
    enable = true;

    settings = {
      delay = 0;
    };
  };
}
