{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins = {
    conform-nvim = {
      settings = {
        formatters_by_ft.markdown = [
          "squeeze_blanks"
          "trim_whitespace"
          "trim_newlines"
        ];
      };
    };
    render-markdown = {
      enable = true;
      settings = {
        latex.enabled = false;
      };
    };
    lint = {
      lintersByFt = {
        markdown = ["markdownlint"];
      };
      linters = {
        markdownlint = {
          cmd = lib.getExe pkgs.markdownlint-cli;
        };
      };
    };
    lsp = {
      servers = {
        marksman.enable = true;
      };
    };
  };
}
