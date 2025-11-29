{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.bash = ["shfmt"];
          formatters = {
            shfmt.command = lib.getExe pkgs.shfmt;
          };
        };
      };
      lint = {
        lintersByFt = {
          cmake = ["shellcheck"];
        };
        linters = {
          shellcheck.cmd = lib.getExe pkgs.shellcheck;
        };
      };
      lsp = {
        servers = {
          bashls.enable = true;
        };
      };
    };
  };
}
