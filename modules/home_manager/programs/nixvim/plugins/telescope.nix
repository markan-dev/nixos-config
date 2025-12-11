{pkgs, ...}: {
  programs.nixvim = {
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
          find_files = {
            previewer = false;
          };
        };
        defaults = {
          prompt_prefix = "❱ ";
          selection_caret = "  ";
          sorting_strategy = "ascending";
          layout_config = {
            horizontal = {
              prompt_position = "top";
              preview_width = 0.5;
            };
          };
        };
      };

      keymaps = {
        "<leader>sh" = {
          mode = "n";
          action = "help_tags";
          options.desc = "[S]earch [H]elp";
        };
        "<leader>sk" = {
          mode = "n";
          action = "keymaps";
          options.desc = "[S]earch [K]eymaps";
        };
        "<leader>sf" = {
          mode = "n";
          action = "find_files";
          options.desc = "[S]earch [F]iles";
        };
        "<leader>sc" = {
          mode = "n";
          action = "commands";
          options.desc = "[S]earch [C]ommands";
        };
        "<leader>sw" = {
          mode = "n";
          action = "grep_string";
          options.desc = "[S]earch current [W]ord";
        };
        "<leader>sg" = {
          mode = "n";
          action = "git_files";
          options.desc = "[S]earch [G]it files";
        };
        "<leader>sl" = {
          mode = "n";
          action = "live_grep";
          options.desc = "[S]earch by [L]ive grep";
        };
        "<leader>sd" = {
          mode = "n";
          action = "diagnostics";
          options.desc = "[S]earch [D]iagnostics";
        };
        "<leader>sr" = {
          mode = "n";
          action = "resume";
          options.desc = "[S]earch [R]esume";
        };
        "<leader>s." = {
          mode = "n";
          action = "oldfiles";
          options.desc = "[S]earch Recent Files ('.' for repeat)";
        };
        "<leader><leader>" = {
          mode = "n";
          action = "buffers";
          options.desc = "[ ] Find existing buffers";
        };
      };
    };
  };
}
