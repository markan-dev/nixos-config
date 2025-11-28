{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.cmake = ["cmake_format"];
          formatters = {
            cmake_format.command = lib.getExe pkgs.cmake-format;
          };
        };
      };
      lint = {
        lintersByFt = {
          cmake = ["cmake_lint"];
        };
        linters = {
          cmake_lint.cmd = lib.getExe pkgs.cmake-lint;
        };
      };
      cmake-tools.enable = true;
      lsp = {
        servers = {
          neocmake.enable = true;
        };
      };
    };
  };
}
