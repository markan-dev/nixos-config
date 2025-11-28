{
  lib,
  pkgs,
  ...
}: {
  home.file.".config/yamlfmt/.yamlfmt".source = ./.yamlfmt;
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.yaml = ["yamlfmt"];
          formatters = {
            yamlfmt.command = lib.getExe pkgs.yamlfmt;
          };
        };
      };
      lint = {
        lintersByFt = {
          yaml = ["yamllint"];
        };
        linters = {
          yamllint.cmd = lib.getExe pkgs.yamllint;
        };
      };
      lsp = {
        servers = {
          yamlls.enable = true;
        };
      };
    };
  };
}
