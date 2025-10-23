{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
  global = config.custom.global;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.userSettings = {
      buffer_font_family = global.fontFamily;
      buffer_font_size = 17;
      buffer_line_height = "standard";
      close_on_file_delete = true;
      cursor_shape = "block";
      debugger.dock = "right";
      format_on_save = "on";
      max_tabs = 1;
      outline_panel.default_width = 400;
      preferred_line_length = 80;
      relative_line_numbers = true;
      restore_on_startup = "last_workspace";
      show_signature_help_after_edits = true;
      soft_wrap = "preferred_line_length";
      tab_size = 4;
      ui_font_family = global.fontFamily;
      ui_font_size = 18;
      use_smartcase_search = true;
      vertical_scroll_margin = 20;
      wrap_guides = [80];

      languages = {
        Nix = {
          formatter.external = {
            command = "alejandra";
            arguments = ["--quiet" "--"];
          };
        };
        Python = {
          code_actions_on_format = {
            "source.fixAll.ruff" = true;
          };
          language_servers = [
            "pylsp"
            "pyright"
            "basedpyright"
            "ruff"
          ];
        };
      };

      lsp = {
        rust-analyzer.initialization_options = {
          rustfmt.extraArgs = ["--unstable-features"];
          check.command = "clippy";
        };
        nil.settings.flake = {
          autoArchive = true;
          autoEvalInputs = true;
        };
        basedpyright.settings.analysis = {
          diagnosticMode = "workspace";
        };
      };

      load_direnv = "shell_hook";

      diagnostics = {
        include_warnings = true;
        inline.enabled = true;
      };

      terminal = {
        dock = "right";
        font_family = global.fontFamily;
        font_size = 17;
        line_height = "standard";
        default_width = 960;
      };

      project_panel = {
        entry_spacing = "standard";
        default_width = 400;
      };

      git_panel = {
        status_style = "label_color";
        default_width = 400;
      };
    };
  };
}
