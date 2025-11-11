{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.nix = ["alejandra"];
          formatters = {
            alejandra.command = lib.getExe pkgs.alejandra;
          };
        };
      };
      lsp = {
        servers = {
          nil_ls = {
            enable = true;
            settings = {
              nix.flake.autoArchive = true;
            };
          };
          nixd.enable = true;
        };
      };
    };
  };
}
