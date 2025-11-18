{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>a";
      action.__raw = ''
        function()
          harpoon:list():add()
        end
      '';
    }
    {
      mode = "n";
      key = "<C-F>";
      action.__raw = ''
        function()
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end
      '';
    }
    {
      mode = "n";
      key = "<C-S-P>";
      action.__raw = ''
        function()
          harpoon:list():prev()
        end
      '';
    }
    {
      mode = "n";
      key = "<C-S-N>";
      action.__raw = ''
        function()
          harpoon:list():next()
        end
      '';
    }
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<CR>";
    }
    {
      mode = "n";
      key = "ga.";
      action = "<cmd>TextCaseOpenTelescope<CR>";
      options.desc = "Set Text Case";
    }
    {
      mode = "v";
      key = "ga.";
      action = "<cmd>TextCaseOpenTelescope<CR>";
      options.desc = "Set Text Case";
    }
    {
      mode = "t";
      key = "<Esc><Esc>";
      action = "<C-\\><C-n>";
      options.desc = "Exit terminal mode";
    }
    {
      mode = "n";
      key = "<left>";
      action = "<cmd>echo 'Use h to move!!'<CR>";
    }
    {
      mode = "n";
      key = "<right>";
      action = "<cmd>echo 'Use l to move!!'<CR>";
    }
    {
      mode = "n";
      key = "<up>";
      action = "<cmd>echo 'Use k to move!!'<CR>";
    }
    {
      mode = "n";
      key = "<down>";
      action = "<cmd>echo 'Use j to move!!'<CR>";
    }
    {
      mode = "n";
      key = "<C-h>";
      action = "<C-w><C-h>";
      options.desc = "Move focus to the left window";
    }
    {
      mode = "n";
      key = "<C-l>";
      action = "<C-w><C-l>";
      options.desc = "Move focus to the right window";
    }
    {
      mode = "n";
      key = "<C-j>";
      action = "<C-w><C-j>";
      options.desc = "Move focus to the lower window";
    }
    {
      mode = "n";
      key = "<C-k>";
      action = "<C-w><C-k>";
      options.desc = "Move focus to the upper window";
    }
    {
      mode = "n";
      key = "<leader>tg";
      action = "<cmd>lua _lazygit_toggle()<CR>";
      options.desc = "Toggle Lazy[G]it";
    }
    {
      mode = "n";
      key = "<leader>o";
      action = "<cmd>Oil<CR>";
      options.desc = "Open Oil";
    }
    {
      mode = "n";
      key = "<leader>f";
      action.__raw = ''
        function()
          require('conform').format {
            async = true,
            lsp_format = "fallback"
          }
        end
      '';
      options.desc = "[F]ormat buffer";
    }
    {
      mode = "n";
      key = "grr";
      action.__raw = "require('telescope.builtin').lsp_references";
      options.desc = "LSP: [G]oto [R]eferences";
    }
    {
      mode = "n";
      key = "<leader>tt";
      action = "<cmd>ToggleTerm direction=vertical size=90 name=terminal<CR>";
      options.desc = "[T]oggle [T]erminal";
    }
    {
      mode = "n";
      key = "gri";
      action.__raw = "require('telescope.builtin').lsp_implementations";
      options.desc = "LSP: [G]oto [I]mplementation";
    }
    {
      mode = "n";
      key = "grd";
      action.__raw = "require('telescope.builtin').lsp_definitions";
      options.desc = "LSP: [G]oto [D]efinition";
    }
    {
      mode = "n";
      key = "gO";
      action.__raw = "require('telescope.builtin').lsp_document_symbols";
      options.desc = "LSP: Open Document Symbols";
    }
    {
      mode = "n";
      key = "gW";
      action.__raw = "require('telescope.builtin').lsp_dynamic_workspace_symbols";
      options.desc = "LSP: Open Workspace Symbols";
    }
    {
      mode = "n";
      key = "grt";
      action.__raw = "require('telescope.builtin').lsp_type_definitions";
      options.desc = "LSP: [G]oto [T]ype Definition";
    }
    {
      mode = "n";
      key = "<leader>/";
      action.__raw = ''
        function()
          require('telescope.builtin').current_buffer_fuzzy_find(
            require('telescope.themes').get_dropdown {
              winblend = 10,
              previewer = false
            }
          )
        end
      '';
      options.desc = "[/] Fuzzily search in current buffer";
    }

    {
      mode = "n";
      key = "]c";
      action.__raw = ''
        function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            require('gitsigns').nav_hunk 'next'
          end
        end
      '';
      options.desc = "Jump to next Git [C]hange";
    }
    {
      mode = "n";
      key = "[c";
      action.__raw = ''
        function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            require('gitsigns').nav_hunk 'prev'
          end
        end
      '';
      options.desc = "Jump to Previous Git [C]hange";
    }
    {
      mode = "v";
      key = "<leader>hs";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end
      '';
      options.desc = "Git [S]tage Hunk";
    }
    {
      mode = "v";
      key = "<leader>hr";
      action.__raw = ''
        function()
          require('gitsigns').reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end
      '';
      options.desc = "Git [R]eset Hunk";
    }
    {
      mode = "n";
      key = "<leader>hs";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk()
        end
      '';
      options.desc = "Git [S]tage Hunk";
    }
    {
      mode = "n";
      key = "<leader>hr";
      action.__raw = ''
        function()
          require('gitsigns').reset_hunk()
        end
      '';
      options.desc = "Git [R]eset Hunk";
    }
    {
      mode = "n";
      key = "<leader>hS";
      action.__raw = ''
        function()
          require('gitsigns').stage_buffer()
        end
      '';
      options.desc = "Git [S]tage Buffer";
    }
    {
      mode = "n";
      key = "<leader>hu";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk()
        end
      '';
      options.desc = "Git [U]ndo Stage Hunk";
    }
    {
      mode = "n";
      key = "<leader>hR";
      action.__raw = ''
        function()
          require('gitsigns').reset_buffer()
        end
      '';
      options.desc = "Git [R]eset Buffer";
    }
    {
      mode = "n";
      key = "<leader>hp";
      action.__raw = ''
        function()
          require('gitsigns').preview_hunk()
        end
      '';
      options.desc = "Git [P]review Hunk";
    }
    {
      mode = "n";
      key = "<leader>hb";
      action.__raw = ''
        function()
          require('gitsigns').blame_line({ full = true })
        end
      '';
      options.desc = "Git [B]lame Line";
    }
    {
      mode = "n";
      key = "<leader>hd";
      action.__raw = ''
        function()
          require('gitsigns').diffthis()
        end
      '';
      options.desc = "Git [D]iff Against Index";
    }
    {
      mode = "n";
      key = "<leader>hD";
      action.__raw = ''
        function()
          require('gitsigns').diffthis '@'
        end
      '';
      options.desc = "Git [D]iff Against Last Commit";
    }
    {
      mode = "n";
      key = "<leader>tb";
      action.__raw = ''
        function()
          require('gitsigns').toggle_current_line_blame()
        end
      '';
      options.desc = "[T]oggle Git Show [B]lame Line";
    }
    {
      mode = "n";
      key = "<leader>hi";
      action.__raw = ''
        function()
          require('gitsigns').preview_hunk_inline()
        end
      '';
      options.desc = "[T]oggle Git Show [D]eleted";
    }
  ];
}
