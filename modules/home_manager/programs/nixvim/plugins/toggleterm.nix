{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.toggleterm = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      float_opts = {
        border = "rounded";
        height = 32;
        width = 128;
      };
    };
  };
}
