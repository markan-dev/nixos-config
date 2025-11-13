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
    ./keymaps.nix
    ./languages
    ./plugins
  ];

  config = lib.mkIf cfg.enable {
    programs.nixvim = {
      enable = true;

      colorschemes = {
        onedark.enable = true;
      };

      globals = {
        mapleader = " ";
        maplocalleader = " ";
        have_nerd_font = true;
      };

      clipboard = {
        providers.wl-copy.enable = true;
        register = "unnamedplus";
      };

      opts = {
        breakindent = true;
        colorcolumn = ["+1"];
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
        {
          event = ["BufEnter"];
          group = "text_width";
          callback.__raw = ''
            function()
              vim.opt_local.textwidth = 80
            end
          '';
        }
      ];

      autoGroups = {
        text_width.clear = true;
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
          signs.text.__raw = ''
            {
              [vim.diagnostic.severity.ERROR] = '󰅚 ',
              [vim.diagnostic.severity.WARN] = '󰀪 ',
              [vim.diagnostic.severity.INFO] = '󰋽 ',
              [vim.diagnostic.severity.HINT] = '󰌶 ',
            }
          '';
          virtual_text.source = "if_many";
        };
      };
    };
  };
}
