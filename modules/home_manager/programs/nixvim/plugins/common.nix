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
      mini-icons.enable = true;
      modicator.enable = true;
      notify.enable = true;
      nvim-autopairs.enable = true;
      nvim-surround.enable = true;
      oil.enable = true;
      quicker.enable = true;
      todo-comments.enable = true;
      treesitter-textobjects.enable = true;
      treesj.enable = true;
      web-devicons.enable = true;
    };

    extraPlugins = with pkgs.vimPlugins; [
      sort-nvim
      statuscol-nvim
      text-case-nvim
      vim-rooter
    ];

    extraConfigLua = ''
      require("sort").setup({})
      require("statuscol").setup({ relculright = true })
      require("textcase").setup({})
    '';
  };
}
