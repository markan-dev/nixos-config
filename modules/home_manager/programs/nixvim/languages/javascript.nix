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
    lint = {
      lintersByFt = {
        javascript = ["eslint"];
      };
      linters = {
        eslint.cmd = lib.getExe pkgs.eslint_d;
      };
    };
    lsp = {
      servers = {
        ts_ls.enable = true;
      };
    };
  };
}
