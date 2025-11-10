{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<CR>";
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
      options = {
        desc = "Move focus to the right window";
      };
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
      key = "<leader>g";
      action = "<cmd>LazyGit<CR>";
      options = {
        silent = true;
        noremap = true;
      };
    }
    {
      mode = "n";
      key = "<leader>f";
      action.__raw = ''
        function()
          require('conform').format {
            async = true,
            lsp_fallback = true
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
      key = "<leader>s/";
      action.__raw = ''
        function()
          require('telescope.builtin').live_grep {
            grep_open_files = true,
            prompt_title = 'Live Grep in Open Files'
          }
        end
      '';
      options.desc = "[S]earch [/] in Open Files";
    }
  ];
}
