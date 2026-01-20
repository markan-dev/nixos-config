{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.treesj = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      max_join_length = 80;
      use_default_keymaps = false;
    };
  };
}
