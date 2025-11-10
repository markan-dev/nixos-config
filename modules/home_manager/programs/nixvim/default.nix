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
    ./plugins
    ./keymaps.nix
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
        breakindent = true;
        confirm = true;
        cursorline = true;
        hlsearch = true;
        ignorecase = true;
        inccommand = "split";
        list = true;
        listchars.__raw = ''
          {
            tab = '» ',
            trail = '·',
            nbsp = '␣'
          }
        '';
        mouse = "a";
        number = true;
        relativenumber = true;
        scrolloff = 20;
        showmode = false;
        signcolumn = "yes";
        smartcase = true;
        splitbelow = true;
        splitright = true;
        timeoutlen = 300;
        undofile = true;
        updatetime = 250;
      };

      autoCmd = [
        {
          event = ["TextYankPost"];
          desc = "Highlight when yanking (copying) text";
          group = "highlight_yank";
          callback.__raw = ''
            function()
              vim.hl.on_yank()
            end
          '';
        }
        {
          event = ["BufEnter" "BufWritePost" "InsertLeave"];
          group = "lint";
          callback.__raw = ''
            function()
              if vim.opt_local.modifiable:get() then
                require('lint').try_lint()
              end
            end
          '';
        }
      ];

      autoGroups = {
        highlight_yank.clear = true;
        lint.clear = true;
      };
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
            {
              text = {
                [vim.diagnostic.severity.ERROR] = '󰅚 ',
                [vim.diagnostic.severity.WARN] = '󰀪 ',
                [vim.diagnostic.severity.INFO] = '󰋽 ',
                [vim.diagnostic.severity.HINT] = '󰌶 ',
              },
            }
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
    };
  };
}
