{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins.conform-nvim = {
    enable = true;

    settings = {
      format_on_save = ''
        {
          timeout_ms = 300,
          lsp_format = "fallback",
        }
      '';

      formatters_by_ft = {
        bash = [
          "shellcheck"
          "shellharden"
          "shfmt"
        ];
        cpp = ["clang_format"];
        javascript = ["prettierd"];
        lua = ["stylua"];
        python = ["ruff"];
      };

      formatters = {
        clang_format.command = lib.getExe' pkgs.clang-tools "clang-format";
        prettierd.command = lib.getExe pkgs.prettierd;
        ruff.command = lib.getExe pkgs.ruff;
        shellcheck.command = lib.getExe pkgs.shellcheck;
        shellharden.command = lib.getExe pkgs.shellharden;
        shfmt.command = lib.getExe pkgs.shfmt;
        stylua.command = lib.getExe pkgs.stylua;
      };
    };
  };
}
