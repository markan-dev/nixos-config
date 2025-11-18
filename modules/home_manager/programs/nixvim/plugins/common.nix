{pkgs, ...}: {
  programs.nixvim = {
    plugins = {
      colorizer.enable = true;
      comment.enable = true;
      fidget.enable = true;
      guess-indent.enable = true;
      hardtime.enable = true;
      image.enable = true;
      lazygit.enable = true;
      lexima.enable = true;
      lint.enable = true;
      mini-icons.enable = true;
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
      text-case-nvim
      vim-rooter
    ];

    extraConfigLua = ''
      require("sort").setup({})
      require("textcase").setup({})
    '';
  };
}
