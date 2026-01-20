{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.tiny-inline-diagnostic = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      options = {
        show_source.enabled = true;
        use_icons_from_diagnostic = true;
      };
      preset = "simple";
    };
  };
}
