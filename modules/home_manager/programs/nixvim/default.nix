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
    luaConfig = lib.mkOption {default = [];};
  };

  imports = [
    inputs.nixvim.homeModules.nixvim
    ./keymaps.nix
    ./plugins
  ];

  config = lib.mkIf cfg.enable {
    programs.nixvim = {
      enable = true;
      extraConfigLua = lib.concatLines cfg.luaConfig;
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

      highlight = with config.colorScheme.palette; {
        BlinkCmpDoc = {bg = "#${base00}";};
        BlinkCmpDocBorder = {bg = "#${base00}";};
        BlinkCmpMenu = {bg = "#${base00}";};
        BlinkCmpMenuBorder = {bg = "#${base00}";};
      };

      opts = {
        winborder = "rounded";
        breakindent = true;
        colorcolumn = ["+1"];
        confirm = true;
        cursorline = true;
        expandtab = true;
        hlsearch = true;
        ignorecase = true;
        inccommand = "split";
        linebreak = true;
        list = true;
        listchars.__raw = ''
          {
            nbsp = '␣',
            tab = '» ',
            trail = '·',
          }
        '';
        mouse = "a";
        number = true;
        relativenumber = true;
        scrolloff = 20;
        sessionoptions = lib.concatStringsSep "," [
          "blank"
          "buffers"
          "curdir"
          "folds"
          "help"
          "tabpages"
          "winsize"
          "winpos"
          "terminal"
          "localoptions"
        ];
        shiftwidth = 4;
        showmode = false;
        signcolumn = "yes";
        smartcase = true;
        splitbelow = true;
        splitright = true;
        swapfile = false;
        tabstop = 4;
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
        highlight_yank.clear = true;
        lint.clear = true;
        text_width.clear = true;
      };

      diagnostic = {
        settings = {
          signs.text.__raw = ''
            {
              [vim.diagnostic.severity.ERROR] = '󰅚 ',
              [vim.diagnostic.severity.WARN] = '󰀪 ',
              [vim.diagnostic.severity.INFO] = '󰋽 ',
              [vim.diagnostic.severity.HINT] = '󰌶 ',
            }
          '';
        };
      };
    };
  };
}
