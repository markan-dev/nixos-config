{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.cpp = ["clang_format"];
          formatters = {
            clang_format.command = lib.getExe' pkgs.clang-tools "clang-format";
          };
        };
      };
      lsp = {
        servers = {
          clangd = {
            enable = true;
            package = null;
          };
        };
      };
    };
  };
}
