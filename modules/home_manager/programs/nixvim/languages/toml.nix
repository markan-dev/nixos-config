{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.toml = ["toml_sort"];
          formatters = {
            toml_sort.command = lib.getExe pkgs.toml-sort;
          };
        };
      };
      lsp = {
        servers = {
          taplo.enable = true;
        };
      };
    };
  };
}
