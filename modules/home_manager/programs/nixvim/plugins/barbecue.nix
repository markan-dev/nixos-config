{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.barbecue = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      theme.__raw = with config.colorScheme.palette; ''
        {
          normal = { bg = "#${base00}" },
        }
      '';
    };
  };
}
