{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.render-markdown = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      latex.enabled = false;
    };
  };
}
