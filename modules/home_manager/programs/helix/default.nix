{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.helix;
in {
  options.custom.programs.helix = {
    enable = lib.mkEnableOption "helix";
  };

  config = lib.mkIf cfg.enable {
    programs.helix = {
      enable = true;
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
            display-inlay-hints = true;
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
              "spacer"
              "workspace-diagnostics"
              "file-name"
              "file-modification-indicator"
            ];
            center = [];
            right = [
              "spinner"
              "selections"
              "file-encoding"
              "file-type"
              "position"
            ];
          };
          trim-final-newlines = true;
          trim-trailing-whitespace = true;
        };
      };
      languages = {
        language-server = {
          rust-analyzer = {
            config = {
              check.command = "clippy";
            };
          };
        };
        language = [
          {
            name = "nix";
            auto-format = true;
            formatter.command = "alejandra";
            language-servers = ["nil" "nixd"];
          }
        ];
      };
    };
  };
}
