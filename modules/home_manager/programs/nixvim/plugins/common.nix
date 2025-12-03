{pkgs, ...}: {
  programs.nixvim = {
    plugins = {
      bufdelete.enable = true;
      cmake-tools.enable = true;
      comment.enable = true;
      fidget.enable = true;
      guess-indent.enable = true;
      hardtime.enable = true;
      image.enable = true;
      lazygit.enable = true;
      lexima.enable = true;
      mini-icons.enable = true;
      notify.enable = true;
      nvim-autopairs.enable = true;
      nvim-surround.enable = true;
      oil.enable = true;
      quicker.enable = true;
      refactoring.enable = true;
      todo-comments.enable = true;
      treesitter-textobjects.enable = true;
      treesj.enable = true;
      ts-autotag.enable = true;
      web-devicons.enable = true;
    };

    extraPlugins = with pkgs.vimPlugins; [
      nvim-biscuits
      sort-nvim
      statuscol-nvim
      text-case-nvim
      vim-rooter
    ];
  };

  custom.programs.nixvim.luaConfig = [
    ''
      require("sort").setup({})
      require("nvim-biscuits").setup({ cursor_line_only = true })
      require("statuscol").setup({ relculright = true })
      require("textcase").setup({})
    ''
  ];
}
