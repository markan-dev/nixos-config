{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      format_on_save = ''
        {
          timeout_ms = 300,
          lsp_format = "fallback",
        }
      '';
      formatters = {
        squeeze_blanks.command = lib.getExe' pkgs.coreutils "cat";
      };
      formatters_by_ft = {
        "_" = [
          "squeeze_blanks"
          "trim_whitespace"
          "trim_newlines"
        ];
      };
    };
  };
}
