{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins.lint = {
      enable = true;

      lintersByFt = {
        bash = ["shellcheck"];
        c = ["clangtidy"];
        cmake = ["cmakelint"];
        cpp = ["clangtidy"];
        css = ["stylelint"];
        fish = ["fish"];
        gdscript = ["gdlint"];
        go = ["golangcilint"];
        html = ["htmlhint"];
        javascript = ["biomejs"];
        json = ["jsonlint"];
        lua = ["luacheck"];
        make = ["checkmake"];
        markdown = ["markdownlint"];
        nix = ["deadnix"];
        python = ["ruff"];
        sh = ["shellcheck"];
        sql = ["sqlfluff"];
        swift = ["swiftlint"];
        typescript = ["biomejs"];
        yaml = ["yamllint"];
      };

      linters = {
        checkmake.cmd = lib.getExe pkgs.checkmake;
        checkstyle.cmd = lib.getExe pkgs.checkstyle;
        clangtidy.cmd = lib.getExe' pkgs.clang-tools "clang-tidy";
        cmakelint.cmd = lib.getExe' pkgs.cmake-format "cmake-lint";
        deadnix.cmd = lib.getExe pkgs.deadnix;
        fish.cmd = lib.getExe pkgs.fish;
        gdlint.cmd = lib.getExe' pkgs.gdtoolkit_4 "gdlint";
        golangcilint.cmd = lib.getExe pkgs.golangci-lint;
        htmlhint.cmd = lib.getExe pkgs.htmlhint;
        jsonlint.cmd = lib.getExe pkgs.nodePackages.jsonlint;
        luacheck.cmd = lib.getExe pkgs.luaPackages.luacheck;
        markdownlint.cmd = lib.getExe pkgs.markdownlint-cli;
        shellcheck.cmd = lib.getExe pkgs.shellcheck;
        sqlfluff.cmd = lib.getExe pkgs.sqlfluff;
        statix.cmd = lib.getExe pkgs.statix;
        stylelint.cmd = lib.getExe pkgs.stylelint;
        yamllint.cmd = lib.getExe pkgs.yamllint;
      };
    };
  };
}
