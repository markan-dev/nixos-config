{pkgs, ...}: {
  programs.nixvim = {
    plugins = {
      auto-session.enable = true;
      colorizer.enable = true;
      comment.enable = true;
      fidget.enable = true;
      guess-indent.enable = true;
      harpoon.enable = true;
      image.enable = true;
      lazygit.enable = true;
      lexima.enable = true;
      lint.enable = true;
      lualine.enable = true;
      marks.enable = true;
      modicator.enable = true;
      nvim-autopairs.enable = true;
      nvim-surround.enable = true;
      oil.enable = true;
      quicker.enable = true;
      todo-comments.enable = true;
      toggleterm.enable = true;
      treesitter-textobjects.enable = true;
      treesj.enable = true;
      web-devicons.enable = true;
    };
    extraPlugins = with pkgs.vimPlugins; [
      sort-nvim
      text-case-nvim
    ];
    extraConfigLua = ''
      require("sort").setup({})
      require("textcase").setup({})

      local Terminal  = require('toggleterm.terminal').Terminal
      local lazygit = Terminal:new({
        cmd = "lazygit",
        display_name = "lazygit",
        direction = "float",
        hidden = true,
      })

      function _lazygit_toggle()
        lazygit:toggle()
      end
    '';
  };
}
