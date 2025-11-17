{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.text = [
            "squeeze_blanks"
            "trim_whitespace"
            "trim_newlines"
          ];
          formatters = {
            squeeze_blanks.command = lib.getExe' pkgs.coreutils "cat";
          };
        };
      };
    };
  };
}
