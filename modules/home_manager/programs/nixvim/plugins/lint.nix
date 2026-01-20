{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.lint = lib.mkIf cfg.enable {
    enable = true;

    linters = {
      cmake_lint.cmd = lib.getExe pkgs.cmake-lint;
      markdownlint.cmd = lib.getExe pkgs.markdownlint-cli;
      shellcheck.cmd = lib.getExe pkgs.shellcheck;
      yamllint.cmd = lib.getExe pkgs.yamllint;
    };

    lintersByFt = {
      bash = ["shellcheck"];
      cmake = ["cmake_lint"];
      markdown = ["markdownlint"];
      yaml = ["yamllint"];
    };
  };
}
