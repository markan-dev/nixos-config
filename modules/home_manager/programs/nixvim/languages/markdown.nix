{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins = {
    render-markdown.enable = true;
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
