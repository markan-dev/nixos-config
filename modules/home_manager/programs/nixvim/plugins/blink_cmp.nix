{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins = lib.mkIf cfg.enable {
    friendly-snippets.enable = true;
    blink-cmp = {
      enable = true;

      settings = {
        signature.enabled = true;
        cmdline.completion = {
          menu.auto_show = true;
        };
        completion = {
          documentation = {
            auto_show = true;
            auto_show_delay_ms = 0;
          };
          menu = {
            draw = {
              columns = [
                ["label"]
                ["kind_icon"]
                ["kind"]
              ];
            };
          };
        };
      };
    };
  };
}
