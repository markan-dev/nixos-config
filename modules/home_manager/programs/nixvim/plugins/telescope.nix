{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim = lib.mkIf cfg.enable {
    extraPackages = with pkgs; [
      fd
    ];

    plugins.telescope = {
      enable = true;

      extensions = {
        frecency.enable = true;
        fzf-native.enable = true;
        ui-select.enable = true;
      };

      luaConfig.content = ''
        require('telescope').load_extension('textcase')
      '';

      settings = {
        pickers = {
          buffers.mappings = {
            i = {
              "<C-d>" = "delete_buffer";
            };
          };
        };
        defaults = {
          prompt_prefix = "❱ ";
          selection_caret = "  ";
          sorting_strategy = "ascending";
          layout_config = {
            horizontal = {
              prompt_position = "top";
            };
          };
        };
      };

      keymaps = {
        "<leader>sh" = {
          mode = "n";
          action = "help_tags";
          options.desc = "Search help";
        };
        "<leader>sk" = {
          mode = "n";
          action = "keymaps";
          options.desc = "Search keymaps";
        };
        "<leader>sc" = {
          mode = "n";
          action = "commands";
          options.desc = "Search commands";
        };
        "<leader>sw" = {
          mode = "n";
          action = "grep_string";
          options.desc = "Search current word";
        };
        "<leader>sF" = {
          mode = "n";
          action = "find_files";
          options.desc = "Search files";
        };
        "<leader>sg" = {
          mode = "n";
          action = "live_grep";
          options.desc = "Search by live grep";
        };
        "<leader>sd" = {
          mode = "n";
          action = "diagnostics";
          options.desc = "Search diagnostics";
        };
        "<leader>sr" = {
          mode = "n";
          action = "resume";
          options.desc = "Search resume";
        };
        "<leader>s." = {
          mode = "n";
          action = "oldfiles";
          options.desc = "Search recent files ('.' for repeat)";
        };
        "<leader><leader>" = {
          mode = "n";
          action = "buffers";
          options.desc = "Find existing buffers";
        };
      };
    };
  };
}
