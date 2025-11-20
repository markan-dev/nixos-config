{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins = {
    conform-nvim = {
      settings = {
        formatters_by_ft.css = ["prettier"];
        formatters = {
          prettier.command = lib.getExe pkgs.prettierd;
        };
      };
    };
    lsp = {
      servers = {
        cssls.enable = true;
        stylelint_lsp.enable = true;
      };
    };
  };
}
