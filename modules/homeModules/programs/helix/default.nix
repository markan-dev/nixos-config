{
  flake.homeModules.helix = {
    config,
    lib,
    ...
  }: {
    options.prefs.helix = {
      theme = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.helix;
    in {
      xdg.configFile."helix/snippets".source = ./snippets;

      programs.helix = {
        enable = true;

        themes.custom = {
          inherits = cfg.theme;
          "ui.background" = {};
        };

        settings = {
          theme = "custom";

          editor = {
            auto-pairs = {
              "(" = ")";
              "{" = "}";
              "[" = "]";
              "\"" = "\"";
              "`" = "`";
              "<" = ">";
            };

            color-modes = true;
            completion-timeout = 5;
            completion-trigger-len = 1;
            cursorline = true;
            end-of-line-diagnostics = "warning";
            indent-guides.render = true;
            inline-diagnostics.cursor-line = "hint";
            line-number = "relative";
            lsp.display-progress-messages = true;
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
                "diagnostics"
                "file-name"
                "file-modification-indicator"
                "spinner"
              ];
              right = [
                "workspace-diagnostics"
                "selections"
                "register"
                "position"
              ];
            };

            trim-final-newlines = true;
            trim-trailing-whitespace = true;
          };
        };
      };
    };
  };
}
