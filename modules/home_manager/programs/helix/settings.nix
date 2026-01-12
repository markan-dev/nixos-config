{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.helix;
in {
  programs.helix = lib.mkIf cfg.enable {
    settings = {
      theme = "onedark";
      editor = {
        color-modes = true;
        completion-replace = true;
        completion-trigger-len = 1;
        default-yank-register = "+";
        end-of-line-diagnostics = "warning";
        indent-guides = {
          render = true;
        };
        inline-diagnostics = {
          cursor-line = "hint";
        };
        lsp = {
          display-progress-messages = true;
        };
        rulers = [80];
        scrolloff = 30;
        soft-wrap = {
          enable = true;
          wrap-at-text-width = true;
        };
        statusline = {
          left = [
            "mode"
            "file-name"
            "spinner"
            "file-modification-indicator"
          ];
        };
        trim-final-newlines = true;
        trim-trailing-whitespace = true;
      };
    };
  };
}
