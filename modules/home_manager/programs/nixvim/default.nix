{
  lib,
  config,
  inputs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  options.custom.programs.nixvim = {
    enable = lib.mkEnableOption "nixvim";
  };

  imports = [
    inputs.nixvim.homeModules.nixvim
    # ./plugins
  ];

  config = lib.mkIf cfg.enable {
    programs.nixvim = let
      enable_nerd_fonts = true;
    in {
      enable = true;

      colorschemes = {
        onedark.enable = true;
      };

      globals = {
        mapleader = " ";
        maplocalleader = " ";
        have_nerd_font = enable_nerd_fonts;
      };

      clipboard = {
        providers.wl-copy.enable = true;
        register = "unnamedplus";
      };

      opts = {
        number = true;
        relativenumber = true;
        mouse = "a";
        showmode = false;
        breakindent = true;
        undofile = true;
        ignorecase = true;
        smartcase = true;
        signcolumn = "yes";
        updatetime = 250;
        timeoutlen = 300;

        splitright = true;

        list = true;
        listchars.__raw = "{ tab = '» ', trail = '·', nbsp = '␣' }";

        inccommand = "split";
        cursorline = true;
        scrolloff = 20;
        confirm = true;
        hlsearch = true;
      };

      keymaps = [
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
      ];

      autoGroups = {
        kickstart-highlight-yank = {
          clear = true;
        };
      };

      autoCmd = [
        {
          event = ["TextYankPost"];
          desc = "Highlight when yanking (copying) text";
          group = "kickstart-highlight-yank";
          callback.__raw = ''
            function()
              vim.hl.on_yank()
            end
          '';
        }
      ];

      diagnostic = {
        settings = {
          severity_sort = true;
          float = {
            border = "rounded";
            source = "if_many";
          };
          underline = {
            severity.__raw = ''vim.diagnostic.severity.ERROR'';
          };
          signs.__raw = ''
            vim.g.have_nerd_font and {
              text = {
                [vim.diagnostic.severity.ERROR] = '󰅚 ',
                [vim.diagnostic.severity.WARN] = '󰀪 ',
                [vim.diagnostic.severity.INFO] = '󰋽 ',
                [vim.diagnostic.severity.HINT] = '󰌶 ',
              },
            } or {}
          '';
          virtual_text = {
            source = "if_many";
            spacing = 2;
            format.__raw = ''
              function(diagnostic)
                local diagnostic_message = {
                  [vim.diagnostic.severity.ERROR] = diagnostic.message,
                  [vim.diagnostic.severity.WARN] = diagnostic.message,
                  [vim.diagnostic.severity.INFO] = diagnostic.message,
                  [vim.diagnostic.severity.HINT] = diagnostic.message,
                }
                return diagnostic_message[diagnostic.severity]
              end
            '';
          };
        };
      };

      plugins = {
        web-devicons.enable = enable_nerd_fonts;

        guess-indent = {
          enable = true;
        };
      };
    };
  };
}
