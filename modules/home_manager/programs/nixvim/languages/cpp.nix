{
  lib,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    llvmPackages_latest.lldb
    llvmPackages_latest.libllvm
    llvmPackages_latest.libcxx
    llvmPackages_latest.clang
  ];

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
