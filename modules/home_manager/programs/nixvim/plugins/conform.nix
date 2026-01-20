{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  config = lib.mkIf cfg.enable {
    programs.nixvim.plugins.conform-nvim = {
      enable = true;
      settings = {
        format_on_save = ''
          {
            timeout_ms = 300,
          }
        '';

        formatters_by_ft = {
          sh = ["shfmt"];
          c = ["clang_format"];
          cmake = ["cmake_format"];
          cpp = ["clang_format"];
          css = ["prettier"];
          docker = ["dockerfmt"];
          html = {lsp_format = "prefer";};
          javascript = {lsp_format = "prefer";};
          javascriptreact = {lsp_format = "prefer";};
          json = ["prettier"];
          lua = {lsp_format = "prefer";};
          markdown = ["prettier"];
          nix = ["alejandra"];
          python = ["ruff"];
          rust = {lsp_format = "prefer";};
          toml = ["toml_sort"];
          typescript = {lsp_format = "prefer";};
          yaml = ["yamlfmt"];
          _ = [
            "squeeze_blanks"
            "trim_whitespace"
            "trim_newlines"
          ];
        };

        formatters = {
          alejandra.command = lib.getExe pkgs.alejandra;
          clang_format.command = lib.getExe' pkgs.clang-tools "clang-format";
          cmake_format.command = lib.getExe pkgs.cmake-format;
          dockerfmt.command = lib.getExe pkgs.dockerfmt;
          prettier.command = lib.getExe pkgs.prettierd;
          shfmt.command = lib.getExe pkgs.shfmt;
          squeeze_blanks.command = lib.getExe' pkgs.coreutils "cat";
          toml_sort.command = lib.getExe pkgs.toml-sort;
          yamlfmt.command = lib.getExe pkgs.yamlfmt;
        };
      };
    };

    xdg.configFile."yamlfmt/.yamlfmt".text = ''
      formatter:
        type: basic
        include_document_start: true
    '';
  };
}
