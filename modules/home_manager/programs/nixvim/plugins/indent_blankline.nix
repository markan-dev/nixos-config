{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.indent-blankline = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      indent.char = "▏";
      exclude = {
        buftypes = [
          "terminal"
          "quickfix"
        ];
        filetypes = [
          ""
          "checkhealth"
          "dashboard"
          "help"
          "lspinfo"
          "TelescopePrompt"
          "TelescopeResults"
          "yaml"
        ];
      };
      scope = {
        show_end = false;
      };
    };
  };
}
