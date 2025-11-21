{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins = {
    conform-nvim = {
      settings = {
        formatters_by_ft.python = ["ruff"];
        formatters = {
          ruff.command = lib.getExe pkgs.ruff;
        };
      };
    };
    lsp = {
      servers = {
        basedpyright = {
          enable = true;
          settings = {
            basedpyright = {
              analysis = {
                typeCheckingMode = "strict";
                diagnosticMode = "workspace";
              };
            };
          };
        };
        ruff.enable = true;
      };
    };
  };
}
