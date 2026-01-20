{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.keymaps = lib.mkIf cfg.enable [
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<CR>";
    }
    {
      mode = "n";
      key = "<leader>tt";
      action = "<cmd>ToggleTerm direction=float<CR>";
      options.desc = "Toggle terminal";
    }
    {
      mode = ["n" "v"];
      key = "ga.";
      action = "<cmd>TextCaseOpenTelescope<CR>";
      options.desc = "Rename to other case";
    }
    {
      mode = ["n" "v"];
      key = "ga.";
      action = "<cmd>TextCaseOpenTelescopeLSPChange<CR>";
      options.desc = "LSP rename to other case";
    }
    {
      mode = "v";
      key = "<leader>p";
      action = "\"_dP";
      options.desc = "Paste without changing buffer";
    }
    {
      mode = "t";
      key = "<Esc><Esc>";
      action = "<C-\\><C-n>";
      options.desc = "Exit terminal mode";
    }
    {
      mode = "n";
      key = "K";
      action.__raw = "function() vim.lsp.buf.hover() end";
      options.desc = "Hover";
    }
    {
      mode = "n";
      key = "<leader>m";
      action = "<cmd>TSJToggle<CR>";
      options.desc = "Toggle code block split";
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
          }
        end
      '';
      options.desc = "Format buffer";
    }
    {
      mode = ["n" "v"];
      key = "<leader>R";
      action = "<cmd>GrugFar<CR>";
      options.desc = "Find and replace";
    }
    {
      mode = ["n" "v"];
      key = "<leader>r";
      action = "<cmd>GrugFarWithin<CR>";
      options.desc = "Find and replace in current file";
    }
    {
      mode = "n";
      key = "<leader>q";
      action.__raw = ''
        function()
          require("quicker").toggle()
        end
      '';
      options.desc = "Toggle quickfix";
    }
    {
      mode = "n";
      key = "<leader>g";
      action = "<cmd>Neogit<CR>";
      options.desc = "Open Neogit";
    }
    {
      mode = "n";
      key = "grr";
      action.__raw = "require('telescope.builtin').lsp_references";
      options.desc = "Goto references";
    }
    {
      mode = "n";
      key = "<leader>sf";
      action = "<cmd>Telescope frecency workspace=CWD<CR>";
      options.desc = "Search files";
    }
    {
      mode = "n";
      key = "gri";
      action.__raw = "require('telescope.builtin').lsp_implementations";
      options.desc = "Goto implementation";
    }
    {
      mode = "n";
      key = "grd";
      action.__raw = "require('telescope.builtin').lsp_definitions";
      options.desc = "Goto definition";
    }
    {
      mode = "n";
      key = "gO";
      action.__raw = "require('telescope.builtin').lsp_document_symbols";
      options.desc = "Open document symbols";
    }
    {
      mode = "n";
      key = "gW";
      action.__raw = "require('telescope.builtin').lsp_dynamic_workspace_symbols";
      options.desc = "Open workspace symbols";
    }
    {
      mode = "n";
      key = "grt";
      action.__raw = "require('telescope.builtin').lsp_type_definitions";
      options.desc = "Goto type definition";
    }
    {
      mode = "n";
      key = "<leader>/";
      action.__raw = "require('telescope.builtin').current_buffer_fuzzy_find";
      options.desc = "Search in current buffer";
    }
    {
      mode = "n";
      key = "]c";
      action.__raw = ''
        function()
          if vim.wo.diff then
            vim.cmd.normal { 'c', bang = true }
          else
            require('gitsigns').nav_hunk 'next'
          end
        end
      '';
      options.desc = "Jump to next git change";
    }
    {
      mode = "n";
      key = "[c";
      action.__raw = ''
        function()
          if vim.wo.diff then
            vim.cmd.normal { 'c', bang = true }
          else
            require('gitsigns').nav_hunk 'prev'
          end
        end
      '';
      options.desc = "Jump to previous git change";
    }
    {
      mode = "v";
      key = "<leader>hs";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end
      '';
      options.desc = "Stage hunk";
    }
    {
      mode = "v";
      key = "<leader>hr";
      action.__raw = ''
        function()
          require('gitsigns').reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end
      '';
      options.desc = "Reset hunk";
    }
    {
      mode = "n";
      key = "<leader>hs";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk()
        end
      '';
      options.desc = "Stage hunk";
    }
    {
      mode = "n";
      key = "<leader>hr";
      action.__raw = ''
        function()
          require('gitsigns').reset_hunk()
        end
      '';
      options.desc = "Reset hunk";
    }
    {
      mode = "n";
      key = "<leader>hS";
      action.__raw = ''
        function()
          require('gitsigns').stage_buffer()
        end
      '';
      options.desc = "Stage buffer";
    }
    {
      mode = "n";
      key = "<leader>hu";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk()
        end
      '';
      options.desc = "Unstage hunk";
    }
    {
      mode = "n";
      key = "<leader>hR";
      action.__raw = ''
        function()
          require('gitsigns').reset_buffer()
        end
      '';
      options.desc = "Reset buffer";
    }
    {
      mode = "n";
      key = "<leader>hp";
      action.__raw = ''
        function()
          require('gitsigns').preview_hunk()
        end
      '';
      options.desc = "Preview hunk";
    }
    {
      mode = "n";
      key = "<leader>hb";
      action.__raw = ''
        function()
          require('gitsigns').blame_line({ full = true })
        end
      '';
      options.desc = "Git blame line";
    }
    {
      mode = "n";
      key = "<leader>hd";
      action.__raw = ''
        function()
          require('gitsigns').diffthis()
        end
      '';
      options.desc = "Diff against index";
    }
    {
      mode = "n";
      key = "<leader>hD";
      action.__raw = ''
        function()
          require('gitsigns').diffthis '@'
        end
      '';
      options.desc = "Diff against last commit";
    }
    {
      mode = "n";
      key = "<leader>tb";
      action.__raw = ''
        function()
          require('gitsigns').toggle_current_line_blame()
        end
      '';
      options.desc = "Toggle git blame";
    }
    {
      mode = "n";
      key = "<leader>hi";
      action.__raw = ''
        function()
          require('gitsigns').preview_hunk_inline()
        end
      '';
      options.desc = "Toggle git show deleted";
    }
  ];
}
